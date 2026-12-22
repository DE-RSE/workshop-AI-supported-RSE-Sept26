-- Pandoc filter: adapt report/paper.md to an article-style LaTeX document.
--   * "# Abstract" and "# Keywords" move to the template
--   * text before "# Abstract" is dropped (with a warning)
--   * "Caption: ..." after an image or table becomes a real caption
--   * table columns are sized by content; uncaptioned tables are not numbered
--   * images are copied to <figures_dir> and referenced as figures/<name>
--   * the bibliography goes before "# Appendix"; the appendix sections move
--     up one heading level and are lettered
-- Run from report/, with -M figures_dir=<output folder>/figures.

local str = pandoc.utils.stringify
local figures_dir

local function warn(msg) io.stderr:write("[paper.lua] WARNING: " .. msg .. "\n") end

local function copy_image(src)
  local name = pandoc.path.filename(src)
  local input = assert(io.open(src, "rb"), "image not found: " .. src)
  local output = assert(io.open(pandoc.path.join { figures_dir, name }, "wb"))
  output:write(input:read("a"))
  output:close()
  input:close()
  return "figures/" .. name
end

-- Return the inlines after a leading "Caption:", or nil
local function caption_text(inlines)
  if #inlines == 0 or inlines[1].text ~= "Caption:" then return nil end
  local rest = pandoc.Inlines {}
  for i = 2, #inlines do rest:insert(inlines[i]) end
  while #rest > 0 and (rest[1].t == "Space" or rest[1].t == "SoftBreak") do
    rest:remove(1)
  end
  return rest
end

local function is_para(b) return b and (b.t == "Para" or b.t == "Plain") end

-- Image, optionally followed by a line break and "Caption: ..."
local function to_figure(block)
  local image = block.content[1]
  local rest = pandoc.Inlines {}
  for i = 2, #block.content do rest:insert(block.content[i]) end
  if #rest > 0 and rest[1].t == "SoftBreak" then rest:remove(1) end
  local caption = caption_text(rest)
  if #rest > 0 and not caption then return block end
  if not caption then warn("no caption for " .. image.src) end

  local tex = pandoc.write(pandoc.Pandoc { pandoc.Plain(caption or {}) }, "latex")
  local label = pandoc.path.split_extension(pandoc.path.filename(image.src))
  return pandoc.RawBlock("latex", table.concat({
    "\\begin{figure}[htbp]",
    "\\centering",
    "\\includegraphics[width=\\linewidth,height=0.6\\textheight,keepaspectratio]{"
      .. copy_image(image.src) .. "}",
    "\\caption{" .. tex:gsub("%s+$", "") .. "}",
    "\\label{fig:" .. label:gsub("_", "-") .. "}",
    "\\end{figure}",
  }, "\n"))
end

-- GitHub alerts ("> [!NOTE]"): drop the marker, keep the text
local function clean_quote(quote)
  local first = quote.content[1]
  if is_para(first) and str(first):match("^%[!%u+%]") then
    first.content:remove(1)
    if #first.content > 0 and first.content[1].t == "SoftBreak" then
      first.content:remove(1)
    end
  end
  return quote
end

-- Wide tables: size columns by content (square root, so that long columns do
-- not squeeze short ones) instead of equally. Tables without a caption must not
-- use up a table number.
local function finish_table(tbl)
  if tbl.colspecs[1][2] then
    local weights, total = {}, 0
    local rows = pandoc.List {}  -- new list: extending head.rows would alter the table
    rows:extend(tbl.head.rows)
    for _, part in ipairs(tbl.bodies) do rows:extend(part.body) end
    for i = 1, #tbl.colspecs do
      local longest = 1
      for _, row in ipairs(rows) do
        -- str() would include footnote text, so remove notes first
        local text = str(pandoc.Div(row.cells[i].contents):walk {
          Note = function() return {} end })
        longest = math.max(longest, pandoc.text.len(text))
      end
      weights[i] = math.sqrt(longest)
      total = total + weights[i]
    end
    for i, spec in ipairs(tbl.colspecs) do
      tbl.colspecs[i] = { spec[1], weights[i] / total }
    end
  end
  if #tbl.caption.long == 0 then
    return { pandoc.RawBlock("latex", "{\\def\\LTcaptype{none}"), tbl,
             pandoc.RawBlock("latex", "}") }
  end
  return { tbl }
end

function Pandoc(doc)
  figures_dir = str(assert(doc.meta.figures_dir, "figures_dir is not set"))

  local body = pandoc.Blocks {}
  local abstract, keywords = pandoc.Blocks {}, pandoc.Blocks {}
  local section, in_appendix, bib_done = "front", false, false

  local function add_bibliography()
    body:insert(pandoc.RawBlock("latex",
      "\\bibliographystyle{unsrtnat}\n\\bibliography{paper}"))
    bib_done = true
  end

  for _, block in ipairs(doc.blocks) do
    local skip = false
    if block.t == "Header" and block.level == 1 then
      local title = str(block)
      if title == "Abstract" then
        section, skip = "abstract", true
      elseif title == "Keywords" then
        section, skip = "keywords", true
      else
        section = "body"
        in_appendix = title == "Appendix"
        if in_appendix then
          add_bibliography()
          body:insert(pandoc.RawBlock("latex", "\\clearpage\n\\appendix"))
          skip = true
        end
      end
    elseif block.t == "Header" and in_appendix then
      block.level = block.level - 1
    end

    if skip then
      -- heading is handled by the template
    elseif section == "front" then
      warn("dropped text before the abstract: " .. str(block))
    elseif section == "abstract" then
      abstract:insert(block)
    elseif section == "keywords" then
      keywords:insert(block)
    else
      local previous = body[#body]
      local caption = is_para(block) and caption_text(block.content)
      if caption and previous and previous.t == "Table" then
        previous.caption = pandoc.Caption { pandoc.Plain(caption) }
      elseif is_para(block) and block.content[1].t == "Image" then
        body:insert(to_figure(block))
      elseif block.t == "BlockQuote" then
        body:insert(clean_quote(block))
      else
        if caption then warn("caption without figure or table: " .. str(block)) end
        body:insert(block)
      end
    end
  end

  if #abstract == 0 then error("no '# Abstract' section found") end
  if not bib_done then add_bibliography() end

  doc.meta.abstract = pandoc.MetaBlocks(abstract)
  doc.meta.keywords = pandoc.MetaBlocks(keywords)
  doc.blocks = body:walk { Table = finish_table }
  return doc
end
