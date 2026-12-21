---
title: 'AI supported RSE workshop Göttingen, September 2026'
tags:
  - workshop
  - AI agents
  - RSE practices
authors:
  - name: Inga Ulusoy
    orcid: 0000-0001-7294-4148
    affiliation: "1"
    corresponding: true
  - name: Maxim Scheremetjew
    orcid: 0000-0002-7458-3072
    affiliation: "2, 3"
    corresponding: false
  - name: Kim Tuyen Le
    orcid: 0000-0003-4075-1979
    affiliation: "1"
    corresponding: false
  - name: Other author
    affiliation: 2
affiliations:
  - name: Scientific Software Center, Heidelberg University, Im Neuenheimer Feld 205, 69120 Heidelberg
    index: 1
    ror: 038t36y30
  - name: Max Planck Institute of Molecular Cell Biology and Genetics, Pfotenhauerstr. 108, 01307 Dresden
    index: 2
    ror: 05b8d3w18
  - name: Center for Systems Biology Dresden, Pfotenhauerstr. 108, 01307 Dresden
    index: 3
    ror: 05hrn3e05
  - name: other affiliation
    index: 4
date: 02 November 2026
bibliography: paper.bib
---
Plan to submit to https://riojournal.com/

# Abstract

This report summarizes the workshop on AI-supported Research Software Engineering (RSE) organized by the Interest Group 2 (IG2) of the Alliance Focus on Digitality in Science and the German Research Software Engineering Association (de-RSE e.V.). The workshop aimed to facilitate a community-level exchange on the emerging practices, challenges, and implications of AI-assisted programming and agentic coding for RSE. The report provides an overview of the current state of the field, including practical experiences, discussions, and key outcomes from the workshop. It serves as a foundation for future community-driven initiatives, training activities, and the development of best practices for AI-assisted RSE.

# Keywords

Artificial intelligence, AI agents, AI-assisted programming, AI-supported software development, agentic coding, large-language models, report, research software engineering, RSE, deRSE, workshop

# Introduction and context
With the rise of transformer architectures and more and more capable large-language models (LLMs), the development of models specifically trained for coding has progressed at a rapid rate. The GPT 3.0-based Codex model\cite{chen2021evaluating} was one of the first models trained on publicly available repositories, and was used to power GitHub Copilot which launched in June 2021\cite{friedman2021copilot}. Initially, GitHub Copilot mostly served as an autocompletion tool when it became publicly available in June 2022, being able to predict what should come next in the code or make inline suggestions based on comments or prior code / docstrings. The chat functionality supported the tool later to also serve as a knowledge base and interpreter for the user, starting from the end of December 2023. This ensemble worked quite well for the more common coding languages and libraries, but failed when choosing more recent, or not much used libraries or new releases of libraries (since still the old API was present in the models training data). These limitations for example motivated the development of approaches that supply up-to-date documentation at inference time. One example is Context7 \cite{context7}, a Model Context Protocol (MCP) server that retrieves version-specific library documentation.

A significant developmental step in AI-assisted programming was the emergence of Cursor\cite{anysphere2024cursor}, that provided an AI-native integrated development environment (IDE). Cursor extended the AI-powered code completion with more deeply integrated LLM-based assistance in the development workflows, through codebase-aware interactions, code modifications more strongly driven by natural language, and more and more autonomous editing of files. Its rising popularity reflected a broader shift from code completion toward agentic software development.

In 2025, Anthropic's Claude Code\cite{Anthropic} (February 2025) and OpenAI's Codex\cite{openai2025codex} (May 2025) emerged, and quickly gained traction in the community. These tools represent the transition to agentic coding, as they allow the LLM to interact with its environment. They represent the fundamental shift from coding assistant to an AI agent executing development tasks. These tools can autonomously explore codebases, modify multiple files, execute commands, run tests, and iteratively refine their implementations based on the real-world feedback that they directly interpret. 

Meanwhile, new, more capable LLMs are continue to be developed; while the attention has expanded from the models themselves to the software infrastructure or harness in which they are embedded. A model harness can be defined as the software infrastructure surrounding an LLM; orchestrating its interactions with its environment through external tools and execution environments. The harness manages context, tool access and permissions, and enables iterative execution of multi-step tasks through an agent loop, supported by an autonomous interpretation of an actions result leading to further decisions. Together, the model and the harness constitute the AI agent.

The built-in tools that are typically available to an AI agent include file reading, file creation, bash and python commands, for example. Additional tools and external services can be integrated through mechanisms such as the MCP. 

Alongside these developments, models and their harnesses increasingly offer different reasoning and execution modes. Depending on the model and provider, these may allow users to allocate more computational resources to complex reasoning tasks or choose between faster and more thorough problem-solving approaches. Furthermore, agents can be configured to assume specialized roles, such as planning, code implementation, or code review, through tailored instructions, tools, and workflows.

Extending on these proprietary tools and providers, that could potentially lead to a vendor lock-in, alternative approaches emerged with the aim to reduce dependencies on these systems. Services such as OpenRouter (2023) provided unified API access to different models from various providers\cite{openrouter}. Additionally, lightweight and extensible coding-agent harnesses such as Pi\cite{pi2025} (2025) enabled developers to combine different models with customizable agent workflows and tools. This contributed to a more modular combination of interoperable LLMs, agent harnesses, and model providers, offering greater flexibility and control for the developers.

All of these advancements drastically change the way Research Software Engineers (RSEng) carry out their daily work as research software developers. The coding aspect of Research Software Engineering, and partially also the best practices, are now deeply ingrained in the AI agents, shifting the focus somewhat from the programming task itself to planning, requirements elicitation and code review. One major aspect is the task and requirements specification at the right level of detail to achieve a concise, targeted, and optimal solution; instead of a bloated, unfocused and inconsistent codebase. Again, AI agents have become better and better at supporting software development, while also the practices in using them have evolved at the same time. It should be noted that agentic support does not substitute programming expertise, as the RSEngs still need to make architectural decisions and ensure scientific correctness. 

The daily work of an RSEng does not only change by the way the development tasks have shifted, but also because coding capabilities have become much more widely accessible to researchers. Now also technically less experienced users can, with the help of AI agents, develop software to address their research questions. When these agents are used through their harnesses in a local environment, some of the established software engineering best practices are often automatically adopted, such as version control or unit tests for the code, and the generation of software metadata. However, many researchers interact directly through web-based chat interfaces, which compromises the reproducibility of any code-based analysis. In effect, the fundamental software engineering practices that should be taught to scientists are changing, as well as the technical knowledge, expectations, and needed support that RSEngs encounter when collaborating with them.

In response to these multifaceted changes and continued rapid development of the AI-assisted coding, Interest Group 2 (IG2) of the Alliance Focus on Digitality in Science\cite{ig2} and the German Research Software Engineering Association (de-RSE e.V.)\cite{derse} jointly organized a community workshop on AI-assisted Research Software Engineering. IG2 focuses on the development and use of digital tools in science, including artificial intelligence and machine learning; where digital sovereignty, transparency, reproducibility, and software sustainability are main aspects of the alliance. The de-RSE e.V. meanwhile represents the German Research Software Engineering community at the practitioner level, bringing together professionals engaged in developing research software. The workshop aimed to provide a platform for exchanging experiences with AI coding agents, discussing emerging practices and challenges and their implications for Research Software Engineering (RSE). As such, the workshop objectives were to (1) foster a dialog and exchange in the community about these topics, (2) assess the current state-of-the-art including opportunities and challenges, and (3) work towards a shared understanding of the capabilities, limitations and appropriate use of these tools.

To our knowledge, the only other workshop about the impact of agentic coding on RSE in the European region took place in March 2026 in the UK: "Research Software Engineering in the Age of Generative AI: Building a Community Vision", co-led by the Research Software Alliance (ReSA) and funded by a grant from Schmidt Sciences. This invitation-only workshop brought together experts to discuss the implications of generative AI for Research Software Engineering and develop guiding principles for the community\cite{barker2026research}. In addition, the joint lab Helmholtz Information – Research Software Engineering (HiRSE) organized the seminar series "Summer of AI for RSE", in which community members gave talks on topics such as ethics, training, AI-generated pull requests in open-source projects, and research data management tools\cite{hirseseminar2026}.

While the UK workshop focused on developing a strategic community vision and the HiRSE series presented individual perspectives on AI in RSE in a lecture format, the workshop presented here aimed to facilitate a grassroots, broader practitioner-level exchange. By combining talks with hands-on sessions, it encouraged in-depth discussion among participants.

The purpose of this report is to document an overview of the current state of the field, including practical experiences; and the discussions, emerging best practices and key outcomes of the workshop. The report seeks to provide a foundation for future community-driven initiatives, training activities, and the development of best practices for AI-assisted Research Software Engineering.

# Program structure and methods

The program was structured around concrete and practically relevant topics, combining hands-on sessions on the use of agentic coding tools with essential legal, ethical and security considerations. The intent was to adopt a practice-oriented approach, and encourage the exchange of experiences, rather than focusing on broader aspects such as digital sovereignity, cognitive load, or the changing nature of RSE. Therefore, the program was organized around five keynote sessions, representing the different central aspects of the field: Ethical, legal and security considerations, as well as usability and the impact of these tools on research. The practical sessions were divided into two tracks: **A** for beginners in agentic coding and **B** for the more advanced topics. 

This division aligned well with the self-reported experience levels collected during registration, as roughly half of the participants rated their level as "Beginner" and the other half as "Advanced". In the **A** sessions, the fundamentals of working with coding agents and different development workflows were presented, where in **B**, software verification, validation, and agent customization were shown; in both tracks with the help of hands-on examples. 

All materials are available online\cite{hifis2026workshop}. The keynote talks were also recorded and are available at \cite{}. The abstracts of the keynote talks and hands-on sessions are given in the appendix and on the event website.

In the following, we summarize the keynote talks and hands-on sessions together with the main discussion points.

## Keynote talks 
 
1. **The Ethical Dimensions of Employing AI-based Technologies** (Hermann Diebel-Fischer, ScaDS.AI Dresden/Leipzig and TU Dresden): 
The speaker discussed different branches of ethics: Such as normative ethics, which addresses how individuals ought to act and which moral principles should guide their actions; metaethics, which examines the nature, meaning, truth, and objectivity of moral judgments; and descriptive ethics, which investigates existing moral beliefs, practices, and norms. The speaker emphasized that, when describing something as *ethical*, the underlying moral principles and intended objectives should be made explicit. Similarly, the foundational *values* need to be defined, representing what is considered desirable and worth striving for. Furthermore, the concept of *responsibility* was introduced as a relational concept embedded within a broader institutional framework.

Within this framework, responsibility can be characterized by several dimensions: who is responsible (subject), what they are responsible for (object), on what grounds (reason), according to which criteria or standards, and to whom they are accountable. Applying this framework to research software engineering, RSEngs have a responsibility to maintain their own professional skills and competencies. In this context, the potential for de-skilling through the use of generative AI should be considered\cite{kosmyna2025brainchatgptaccumulationcognitive}, particularly as it may create dependencies on technologies that are neither owned nor controlled by the individual.

Beyond their individual responsibilities, RSEngs are also accountable to their professional community. The widespread adoption of chatbots and vibe coding may negatively affect forums, software documentation, and the financial sustainability of open-source software projects\cite{koren2026vibecodingkillsopen}. 

With regard to the software itself and the consequences of its use, RSEngs also bear responsibility for its security. For example, the manipulation or theft of research data can have devastating consequences for individual researchers, the wider research community, and society.

Finally, the speaker discussed approaches to evaluating the use of AI-based technologies. He recommended that: (i) RSEngs analyze the responsibility framework applicable to their specific context; (ii) identify their technical and institutional dependencies; (iii) examine what and whom they need to trust; (iv) assess the implicit costs and trade-offs associated with employing generative AI; (v) and adopt threat modeling to systematically identify and evaluate potential security risks.

The subsequent discussion addressed the distribution of ethical responsibility between AI providers and consumers, questioning why ethical considerations often focus on users rather than the technology providers themselves. The speaker highlighted the challenges faced by providers in preventing potential misuse, such as doxing and the creation of harmful deepfakes. The safeguards and restrictions implemented to mitigate these risks may, however, limit the usability of the tools for legitimate purposes. This illustrates the tension between provider-level ethical responsibility and the needs of individual users. 

Another question targeted the distinction between legal and ethical responsibility for software, particularly in distributed development communities where software licenses may limit liability and contributions originate from different individuals and contexts. The speaker emphasized transparency as a means of establishing trust: communicating the effort and care invested in the development process to prevent potential harm, as well as documenting which measures were not taken and why. 

A final question addressed the potential for de-skilling through AI use, challenging whether AI introduces additional risks given that humans are equally capable of making mistakes. The speaker argued that AI does not necessarily exacerbate this problem, but that users should not assume that AI-generated solutions are optimal or appropriate for their specific context. For example, a generated solution may be functional but unnecessarily resource-intensive. The responsibility therefore remains with the user to critically scrutinize AI-generated outputs and assess their suitability.

2. **How are scientists adopting AI coding tools?** (Elle O’Brien, University of Michigan): The second keynote speaker, Elle O’Brien, studies how scientists program with generative AI. While her initial hypothesis was that the adoption of AI coding tools would lead to greater uniformity in scientific programming practices, her observations suggest that these practices are instead becoming more heterogeneous. According to surveys conducted by the speaker in July 2024\cite{obrien2025scientists} and August 2025\cite{obrien2026survey}, most scientists relied on general-purpose chatbots rather than dedicated software development tools. Although a follow-up survey in 2026\cite{hifis2026workshop} indicated a shift towards editor- and terminal-based tools, chatbots remained the predominant choice. Their applications range from understanding unfamiliar programming languages, frameworks, libraries, and legacy code to navigating changes in research environments, disciplinary conventions, and collaborative practices. Common tasks that these are used for include data handling, visualization, and debugging. Many scientists report that validation of the AI-generated code is done by executing it in some form.

The speaker suggested that novice and experienced programmers employ AI coding tools differently: while beginners tend to seek assistance with tasks they cannot accomplish independently, experienced programmers tend to delegate tasks in areas in which they are already confident\cite{obrien2025scientists}.

Based on the 2025 survey, the speaker identified an association between perceived productivity and the amount of AI-generated code that users reported accepting at once\cite{obrien2026survey}. The 2026 survey revealed an overall increase in perceived productivity compared to the previous year, regardless of whether respondents used agentic or non-agentic AI tools. Notably, the most experienced programmers reported delegating the largest number of tasks to AI. However, neither survey identified an association between perceived productivity and code validation practices. This discrepancy between perceived productivity and code validation practices raises concerns about over-reliance on AI coding tools and the reliability of scientific software\cite{obrien2025threats}.

The speaker subsequently discussed two forms of debt associated with AI-assisted software development\cite{obrien2026scientificcode}: *cognitive debt*, referring to the erosion of individual and shared understanding of a codebase, and *intent debt*, referring to insufficiently articulated and documented goals and intentions for both human collaborators and AI systems. 

She further discusses that scientist that use AI agents have to grapple with too much code, and that this leads to quite varied strategies how to handle this; for example: Only commit when they are ready to sign off on the code; *or* let agents commit freely but curate the final diff; *or* read and review specification markdown files instead of the code directly. As such, conventions are fragmented, and the intended reader of a codebase can be ambiguous\cite{obrien2026scientificcode}.

These developments have implications for collaboration between RSEngs and scientists. RSEngs need to be prepared to make project context accessible and transferable across a diverse range of AI coding tools. Teams must also establish which artifacts are intended for AI agents, which are intended for human collaborators, and what level of scrutiny is required for individual commits and pull requests\cite{obrien2026scientificcode}. The speaker concluded by posing a fundamental question to the audience: *Who is scientific code for?* - is it for people, is it for agents, who is it for?

The subsequent discussion addressed the distinction between humans and AI agents as the intended audience of scientific code. While human-readable code and documentation are generally also accessible to AI agents, the reverse is not necessarily true. Although coding agents can adapt to existing coding styles and conventions, maintaining human readability requires deliberate effort and explicit intentions on the part of the developer. Another topic concerned the provenance of AI-generated code and ideas. The speaker noted that practices vary considerably among scientists and that explicitly tracing the origins of generated solutions is not yet a widespread concern. This highlights a potential gap in training. Finally, the discussion addressed the potential overhead arising from scientists and RSEngs using different AI coding tools. The speaker suggested that a lack of interoperability between tools could introduce additional costs in collaborative workflows, although this has yet to be empirically investigated.

3. **Integrated Science Environments: Usability in HPC as the Final Frontier** (Lars Quentin, Julian Kunkel, GWDG): 
The speaker introduced the GWDG as a bridge between science and computational infrastructure, emphasizing the importance of usability in enhancing scientific productivity and bridging knowledge gaps through well-designed interfaces. Using high-performance computing (HPC) as an example, the speaker illustrated how systems designed to deliver extreme computational power and efficient resource utilization often confront users with steep learning curves, fragmented toolchains, and lengthy debugging cycles. Powerful systems do not automatically create productive users. Instead, computational environments should be centered around scientific intent while managing the underlying technical complexity in the background.

To address this challenge, Lars Quentin proposed the concept of an *Integrated Science Environment* (ISE), analogous to an Integrated Development Environment (IDE), but designed as a research-centric workspace. An ISE should connect scientific questions with models and methods, computational resources, data, and workflows, while facilitating analysis, collaboration, and provenance tracking. AI assistance should support the integration and accessibility of these components.

The GWDG is working towards realizing this vision incrementally through several initiatives, including Snakeflow as a workflow builder, semantic data storage, user training, and cloud-based workspaces through JupyterHub. The speaker presented these initiatives in greater detail and provided an outlook towards an agentic science environment, integrating JupyterHub with interfaces to different AI providers and locally hosted models.

The talk concluded with the vision that the next generation of HPC tools should no longer require researchers to think like infrastructure operators. Instead, these tools should enable researchers to express scientific intent, conduct experiments, understand system behavior, analyze results, reproduce scientific findings, and collaborate effectively.

The subsequent discussion addressed the portability and interoperability of integrated science environments across heterogeneous HPC infrastructures. While Snakeflow can be adapted to different clusters and software environments, this requires reconfiguring individual workflow components. Given the heterogeneity of HPC systems and the challenges associated with transferring large datasets between computing centers, the speaker considered a universally unified science environment unlikely. Instead, a landscape of interconnected but largely independent environments may emerge, supported by collaboration and shared developments across computing centers. Regarding the persistence of AI-enabled workspaces, the speaker explained that container lifetimes are tied to Slurm job allocations, allowing users to disconnect and reconnect within the allocated runtime but limiting long-running autonomous agentic workflows. Another concern was the potential for AI coding agents to exacerbate inefficient resource utilization by lowering the barriers to developing and executing computationally demanding software. The speaker acknowledged this risk but emphasized that inefficient software predates generative AI. While computing centers offer services to assess and improve resource utilization, these generally depend on researchers actively seeking support. Systematic mechanisms for identifying persistent resource underutilization are currently lacking, although non-exclusive node allocations can partially mitigate this issue. 

4. **Software rights in times of AI** (Tobias Schlauch, DLR):
The speaker introduced his role in supporting DLR researchers on matters of open-source software and software licensing, emphasizing that he is not a lawyer and that the information presented was based on practical experience rather than constituting legal advice. He introduced the fundamentals of copyright, its application to software, and the concept of authorship. He then discussed different software licenses and their compatibility, explaining how failure to comply with license obligations can constitute copyright infringement. The speaker also outlined the steps necessary to ensure license compliance before distributing software.

Tobias Schlauch subsequently addressed license compliance risks that can be amplified through AI-assisted software development. If AI-generated code reproduces existing copyrighted code, its distribution may be subject to the licensing obligations of the original work. The speaker emphasized that the responsibility for ensuring license compliance lies with the software distributor and cannot simply be delegated to the AI coding tool provider. He therefore recommended treating AI-generated code as low-trust, third-party code. RSEngs should document the use of AI-generated code, for example through the AI Declaration Format or tools such as git-ai, and make use of features provided by AI coding tools, such as code referencing, to identify potential sources. At the institutional level, safe default configurations, guidelines for AI use, and appropriate training should be established. Software publication processes should incorporate code clone detection, and the use of AI tools should also be addressed in contractual agreements.

The speaker then discussed the copyright protection of AI-generated software, where the central question is whether the software constitutes a human intellectual creation. Two examples illustrated this distinction. The first involved a game generated entirely from a single prompt through vibe coding, which would likely not qualify for copyright protection as a software work. The second involved substantial human decision-making throughout the development process and could therefore qualify for copyright protection, insofar as the resulting software reflects human creative contributions and AI serves as a supporting tool. Given the evolving legal landscape, the speaker recommended monitoring legal developments and documenting both AI usage and human decision-making throughout the development process.

The final topic concerned copyright and AI-assisted rewrites of existing software. The first example was the chardet library, historically licensed under LGPL-2.1. The project had been maintained by a contributor for 14 years, while its original developer was no longer actively involved. The LGPL license presented an obstacle to incorporating the library into the Python standard library. The maintainer subsequently rewrote the library using Claude Code and released the new implementation under the MIT license, triggering controversy within the open-source community. The central legal question is whether the rewritten software constitutes an independent implementation or a derivative work of the original code. This question remains unresolved.

The second example was Claw Code, a project inspired by Claude Code following the accidental disclosure of its source code in March 2026. Claw Code claims to be an independent reimplementation of the underlying ideas and concepts without reproducing the original source code. At the time of the talk, no takedown notice against the project had reportedly been issued by Anthropic. Concluding this section, the speaker outlined the boundaries of permissible software reimplementation under copyright law. While observing and studying software to identify its underlying ideas and principles is generally permissible under certain conditions, translating, adapting, or modifying copyrighted source code generally requires authorization from the copyright holder unless permitted by an applicable license.

In closing, Tobias Schlauch emphasized that the value of software extends beyond its source code and includes its maintenance, support, and community. Challenges arising from AI-assisted software rewrites should therefore not be considered exclusively from a legal perspective but should also be discussed and addressed collectively within the open-source community.

[Discussion is missing as video recording for Tobias was missing]

5. **Insecure by design? A human-centric security perspective on AI-assisted software development** (Magdalena Glas):
The speaker introduced her research background in human-centered cybersecurity and cybercrime, emphasizing the role of human behavior in the development of secure software. Secure coding refers to the adoption of software development practices aimed at preventing security vulnerabilities and minimizing opportunities for exploitation. The speaker highlighted that AI-generated code is not inherently secure and that its use can introduce both established and emerging security risks.

One example concerned package hallucinations, where AI models recommend software packages that do not exist. The speaker illustrated this with the commonly hallucinated package `huggingface-cli`, rather than the actual package `huggingface_hub[cli]`. Attackers can exploit such hallucinations by identifying repeatedly suggested package names and publishing malicious packages under those names, a practice referred to as *slopsquatting*. This introduces an additional software supply chain security risk, particularly when coding agents autonomously install dependencies. The speaker also referred to a study reporting security vulnerabilities in more than 65% of the 200 investigated open-source vibe-coded applications\cite{deng2026}.

From a human-centered perspective, the speaker attributed some of these risks to the tendency of developers to overestimate the capabilities of AI systems while underestimating their own expertise. Furthermore, the increasing volume of generated code places additional load on developers, making code reviews and the identification of security vulnerabilities more challenging.

One approach to mitigating these risks is to incorporate security considerations explicitly into prompts and development workflows from the outset\cite{GLAS2026104842}. Rather than treating security as a separate activity performed after code generation, developers should articulate security requirements early in the development process and critically evaluate generated solutions against these requirements. This highlights the importance of security awareness, calibrated trust in AI systems, and human oversight throughout AI-assisted software development.

The subsequent discussion addressed the impact of AI on both the creation and exploitation of security vulnerabilities. The speaker emphasized that AI significantly lowers the barriers to identifying and exploiting vulnerabilities in existing software, while the speed of automated attacks increasingly challenges established detection mechanisms. Regarding the prevalence of vulnerabilities in vibe-coded applications, the discussion highlighted the importance of comparative studies with conventionally developed software to establish whether AI-assisted development leads to higher vulnerability rates. Particular attention was given to the security risks associated with research software. While software that is not publicly deployed has a more limited attack surface, risks such as malicious dependencies arising from package hallucinations remain relevant. Furthermore, research prototypes are often deployed and subsequently left unmaintained, making outdated software stacks an attractive attack surface, particularly within university infrastructures. The discussion also questioned whether AI-generated code is inherently less secure than human-written code. The speaker emphasized that, beyond the quality of individual code contributions, the increasing volume of generated code and the proliferation of dependencies make security oversight more difficult and potentially expand the attack surface. Insecure configurations and insufficiently reviewed defaults constitute additional risks. Finally, the discussion highlighted the importance of designing software under the assumption that errors and vulnerabilities may exist, focusing on containing their potential consequences and maintaining a critical approach to software development regardless of whether AI is involved.

## Hands-on sessions

**Here we need a general summary instead.**


1. **[A1] Building Software by Talking to AI - and Making It Run Faster** (Jaison Lewis, Anja Gerbes, GWDG): This joint workshop brings together two complementary perspectives on AI-assisted software development: building software from scratch using natural language, and optimising existing code using LLM-powered performance analysis. The first session introduces complete beginners to agentic coding using Opencode and SAIA. Participants will learn to direct an AI agent using plain language, plan a project with a reasoning model, and leave with a fully structured project ready to build — no coding experience required. The second session introduces PASCIT (Performance Analysis and Source Code Instrumentation Toolsuite), a framework that uses LLMs to profile, instrument, and automatically optimise research software. Participants will analyse real computational kernels, generate and compare optimised code, and run closed-loop auto-optimisation with hardware performance counters — gaining measurable, empirically validated speedups within the session. Together, the two sessions cover the full arc of modern AI-assisted software work: from describing an idea in plain language and scaffolding a project, to profiling and optimising the code that results. Participants leave with practical experience of both workflows and a clear picture of how AI tools can support researchers and developers at every stage of the software lifecycle.
2. **[A2] Gemini as a Coding Assistant and Debugging Collaborator Using AMERH Framework** (Eman A. M. Amer): As Generative AI (GenAI) becomes increasingly integral to software development, instructional priorities should shift toward training students to use large language models (LLMs) as interactive tutors rather than solely as code generators. This workshop presents AMERH (Ask, Museful, Evaluate, React, and Chain/Refine), a structured framework grounded in Vygotsky’s Zone of Proximal Development (ZPD). The AMERH framework aims to enhance students' programming competencies and address issues arising from copy-paste practices that hinder critical thinking. The workshop positions learners as active participants in their educational process. I will introduce the AMERH Framework as a structured methodology for writing effective prompts, followed by a hands-on coding example that demonstrates how to leverage AMERH to learn programming, such as Python, and utilize AI as an assistant, debugger, and collaborator.
3. **[B1] Quality Assurance in the Age of AI** (Harald Mack, Tuyen Le, SSC): One promise implicit in the current AI hype cycle is that AI transforms tasks from requiring intent, expertise and skill into requiring only intent and a tool. However, experience in engineering tells us that under constraint intent is not enough, and that for all tools, a solid engineering approach is needed to ensure quality and reliability. With agentic AI rapidly becoming ubiquitous, the need for solid principles and workflows to verify and validate these systems. In science, this becomes especially important because it often deals with unique problems and previously unknown patterns and questions. This increases the stakes of AI failure, and thus the need for validation and verification (“are we building the right product” and “are we building the product right”). In this contribution, we will focus on verification, and identify a number of failure modes of AI in scientific contexts. We propose a set of approaches to quality assurance and verification to mitigate them, covering testing, architecture, documentation and auditability, and will work on them practically. Given the fast moving field, participants are invited to contribute their own experiences and approaches to quality assurance in the context of AI in science, aiming for an active exchange of ideas and best practices.   
4. **[B2] Hands-on MCP, SKILL.md and RAG: Enhancing AI agents** (Inga Ulusoy, Sára Veselá): Large language models (LLMs) are the foundation for AI agents, which constitute software systems with planning, reasoning and decision-making capabilities. By providing access to specialized resources, agents can be enhanced through MCPs (model-context protocol\cite{anthropic2024mcp}), skills\cite{agentskills2025} or RAG (retrieval-augmented generation\cite{lewis2020retrieval}). MCPs provide a standardized protocol to supplement AI agents with tools. Key principle of an MCP is the decoupling of tool providers - the MCP server - from the agent capabilities. This allows multiple MCPs to work together or supply a larger software system that is composed of AI agents. On the other hand, AI agents can be supplemented with skills. Skills are declared through SKILL.md files that allow a progressive disclosure of the agent's context. As such, skills provide additional resources to the AI agent as needed. In this hands-on session, we will show how to use MCPs and skills, and which technique serves which purpose. We will also show how this expands on RAG technology with examples.
5. **[A3] AI Declaration Format and AI agent skills for Research Software Engineering** (Faruk Diblen, eScience center): 
Generative AI is transforming Research Software Engineering , but it also introduces critical challenges for scientific integrity, reproducibility, and software sustainability. As open science policies and regulations like the EU AI Act evolve, transparently tracking the provenance of AI-generated code is shifting from a best practice to a strict requirement. In this 90-minute hands-on workshop, we will tackle AI transparency in research workflows using the AI Declaration Format\cite{aideclaration2026} - -a lightweight, machine-readable standard designed to document AI involvement directly within your codebase. We will also use a pack of AI coding agent skills\cite{diblen2026rseng} to maintain the AI declaration file.
What you will do:
- Understand the Stakes: Learn why AI provenance is critical for reproducible science and mitigating the "maintenance debt" of black-box code generation.
- Get Hands-On: Create, validate, and integrate your own AI declarations into a sample repository using the aidecl CLI tool and Web App.
- Shape the Standard: We are actively developing this framework! Throughout the session, we will collect your feedback and ask for your ideas on how to improve the current format and tooling to better serve the RSE community.
- install and use rseng-agent-skills, a pack of research software engineering skills your coding agent applies by itself, so the declaration is maintained automatically
- Both projects are in active development, and we would like to get your feedback.
6. **[A4] Vibe Coding: A Useful Science Tool** (Till Korten): A hands-on session on vibe coding and AI coding agents. It introduces coding agents that work largely autonomously to implement features, fix bugs, and write documentation. Topics include web-based coding workflows using GitHub issues and pull requests, best practices for prompting agents, writing maintainable code, and the strengths and limitations of coding agents for scientific software development.
7. **[B3] Semantic Search using LLMs** (Alexander Schlemmer, IndiScale): Searching semantic data management systems and knowledge graphs is a challenging endeavour. Prevalent semantic query languages like SPARQL are difficult to learn and therefore pose a high barrier to widespread adoption among non-technical users. Large language models  (LLMs) provide a promising way to enable researchers without advanced skills in SPARQL or other domain-specific search languages to perform specific data queries that can be used for subsequent analysis and automation. We have developed an LLM-based query interface for the open-source semantic data management system LinkAhead. Its main component is a translator that converts natural language into LinkAhead's domain-specific query language, CQL. The component can be used with a variety of open-source, open-weight, or proprietary LLMs. Hallucination risks are mitigated through a combination of constrained query generation and human-in-the-loop verification. A graphical interface enables users to inspect generated queries in a structured form before execution, reducing the likelihood of incorrect queries being sent to the LinkAhead backend. This workshop will introduce the design and architecture of the LLM-based translator. Furthermore, we will present validation results and discuss limitations.
7. **[B3] Hands-on agentic coding for research software development: experiences and challenges** (Allard Oelen, TIB):
In this session, we explore practical experiences with agentic coding in the context of research software development at the TIB - Leibniz Information Centre for Science and Technology. Through real-world examples, we demonstrate how agentic approaches support the full development lifecycle, from rapid prototyping to production-ready feature implementation. Topics include agents, agent instructions, MCPs, skills, etc. We will share our experiences regarding workflows, challenges, and best practices for integrating agentic coding into research-driven software projects. Finally, we will explore how the recent developments in agentic coding have already reshaped our workflows and are likely to do so even more in the future.
8. **[B4] From Code Generation to Control: Engineering Reliable Software with AI** (Edwin Carreno, Maxim Scheremetjew): AI-assisted development increases productivity by accelerating code generation; however, it introduces uncertainty in quality, control, and accountability, particularly as large volumes of generated artifacts exceed human capacity for effective review. Without principled integration, these risks can undermine software reliability. This hands-on session introduces a unified, constraint-driven and verification-oriented workflow for integrating AI across the Software Development Life Cycle, grounded in explicit separation of human-critical and AI-supported activities and in the principle that AI-generated artifacts must be validated against formalized requirements prior to integration. Participants will apply techniques for requirement-driven validation, traceability enforcement, and stage-wise verification, ensuring that human oversight governs critical decisions while AI supports generation. The session delivers a reproducible and systematic framework for leveraging AI while preserving reliability, accountability, and engineering rigor.

# Practical experiences

## Keynote talks

**I would include the practical experiences or discussion topics above in the introduction of the keynote sessions.**

### The Ethical Dimensions of Employing AI-based Technologies (Hermann Diebel-Fischer, ScaDS.AI Dresden/Leipzig and TU Dresden)


### How are scientists adopting AI coding tools? (Elle O’Brien, University of Michigan)


### Integrated Science Environments: Usability in HPC as the Final Frontier (Lars Quentin, GWDG)


### Software rights in times of AI (Tobias Schlauch, DLR)


### Insecure by design? A human-centric security perspective on AI-assisted software development (Magdalena Glas)



## Hands-on sessions

### Day 1: Sessions A1, A2, B1, B2

> [!WARNING]
> **TODO:** This section needs to be written.

#### A1: Building Software by Talking to AI - and Making It Run Faster

The 90-minute hands-on session comprised two parts: (i) building software through natural-language interactions with two AI agents (Mistral and GLM), through OpenCode and SAIA; and (ii) profiling, instrumenting, and automatically optimising research software using PASCIT, an AI-powered performance engineering toolkit. The session was attended by approximately **??** participants.

The first part introduced participants to vibe coding, agentic coding, the core development loop, and key safety practices: working in small steps, using scoped prompts, committing frequently, and maintaining human review. The development environment was preconfigured in a JupyterHub-hosted container, so participants only needed their SAIA API keys.

The hands-on exercise of this part focused on building MyBoard, a persistent task management application using only HTML, CSS, and JavaScript. The application was designed to allow users to add, complete, and delete tasks, store them in local storage, and restore them after refreshing the page.

Participants first used Mistral to explore requirements and assumptions, identify potential design issues, and clarify key decisions before coding. Mistral was then tasked with translating these decisions into a concise `SPEC.md` file covering the project's purpose, features, non-features, data, UI flow, and acceptance criteria. It also created the folder structure and files specified in the document, including short placeholder comments. Git was used to create checkpoints throughout the development process.

Next, participants used GLM to implement the application in three incremental phases: (1) building the application shell and empty state, (2) implementing task creation and deletion, and (3) adding controls to toggle task completion while persisting the state in local storage.

The exercise also provided practical experience in communicating issues to AI models and testing application behaviour rather than focusing on code volume.

The second part introduced PASCIT (Performance Analysis and Source Code Instrumentation Toolsuite), covering its key features, underlying workflow, and practical examples. Hands-on exercises covered three research computing applications: matrix multiplication, 3D stencil computations, and FFT convolution.

All workshop materials are available on GWDG \cite{a1saia}.

> [!NOTE]
> **TODO:** Add one or two sentences about how participants did in the session. I did not attend this session, so I cannot comment on this.

#### A2: Gemini as a Coding Assistant and Debugging Collaborator Using AMERH Framework

In this session, the contributor introduced AMERH (Ask, Museful, Evaluate, React, and Chain/ Refine), a structured framework for developing effective prompts and optimizing interactions with generative AI models \cite{eman202510.0006}. The framework is grounded in Vygotsky’s Zone of Proximal Development (ZPD).

Each principle was explained using examples of weak and effective prompts:

* **Ask**: Formulate a clear initial question or instruction to establish the primary task.
* **Museful**: Incorporate seven essential elements into the prompt: persona/profession (the role of the AI system), situation (context), intent (goal), concepts (subjects), audience (target group), restrictions (contraints), and task (deliverables). Additional advanced elements were also discussed.
* **Evaluate**: Critically assess prompts for potential bias and evaluate AI-generated responses for factual accuracy, completeness, and overlooked counterarguments. Avoid framing and one-sided questions.
* **React**: Identify gaps, errors, and ambiguities in AI responses and provide specific, constructive feedback to guide the model towards the intended outcome (e.g. like/dislike the answer).
* **Chain/Refine**: *Chain* involves using the output of one step as the input for the next, creating a coherent sequence of interactions. *Refine* focuses on improving the clarity, structure, and style of an existing draft without changing its fundamental objective. This can target the length of the answer, citations, file formats, the medium (e.g. podcast), the tone, output style, geographic location or accessibility; it is not necessary to use all elements.

During the session, participants asked if it is possible to use the framework as a skill; according to the presenter, this is possible but has not been tested yet.

#### B1: Quality Assurance in the Age of AI

The session was attended by approximately 22 participants and lasted 90 minutes, focusing on the verification of AI-assisted software development.

Three key questions in the AI era are explored: (1) Are we building the product right? (2) What changes when we move from coding ourselves to using coding agents? and (3) What is different between verifying classical software and verifying agentic software? Discussions centred on testing and auditability.

The session opened with a three-part introduction to provide context for the hands-on exercises: (i) agentic AI, including its applications, context and harness engineering, and agent architecture; (ii) similarities and differences between LLMs and human users; and (iii) fundamental concepts of software quality assurance.

The software quality segment highlighted how AI coding agents shift verification targets and primary toolsets compared with traditional software development. The discussion drew on both academic literature and contributors' practical experiences. Three verification techniques were selected for the hands-on exercises: (i) test-driven development (TDD), (ii) behaviour-driven development (BDD), and (iii) LLM-as-a-judge.

Participants chose one of three exercises with a tiny Python project that solves a nonlinear ordinary differential equation (ODE),
simulating population dynamics:

1. **TDD for simulation code**: Explore how to improve an agent's fidelity through verifiable, incremental goals.
2. **BDD for a simulation application**: Learn how to structure intent and translate requirements into testable, executable specifications.
3. **Building a verifier for a skill-based agentic bug-fixing workflow**: Apply established testing methods and LLMs to verify an agentic harness element.

Participants were required to prepare their AI agent harness (e.g.\ Claude, Codex, or Pi) in advance. All exercises and their solutions are available on GitHub \cite{qainai}.

The session concluded with an open discussion in which participants shared their experiences and challenges in verifying AI-assisted software development. Key themes included the shift in focus from code to requirements and specifications, its potential impact on the joy of coding, and the need for best practices in behaviour-driven development (BDD), which is not yet widely adopted. The discussion also sparked further conversations throughout the workshop, with presenters receiving questions about verification libraries and techniques, as well as the long-term relevance and sustainability of the presented approaches.


#### B2: Hands-on MCP, SKILL.md and RAG: Enhancing AI agents

This 90-minute session was attended by roughly 25 participants and focused on how to use Model Context Protocol (MCP) and Skills in a research software engineering context.

The session began with an introduction to the architecture and purpose of MCP servers, illustrated by examples from research. Participants then connected their own agentic coding tools to an MCP server.

In the subsequent hands-on exercise, participants developed their own MCP server. Starting from an example script that mocks a research workflow, they transformed the script step by step into MCP tools that the agent could call. Participants then executed the research workflow with and without the MCP server and compared the two approaches in terms of usability and reproducibility.

Next, the anatomy and purpose of skills were introduced with several examples, and participants created a custom skill for the MCP server repository.
The session also outlined how skills and MCP servers complement each other and how both relate to retrieval-augmented generation (RAG).

Most participants were able to follow the instructions and complete the tasks, although some encountered difficulties connecting their coding tool to an MCP server. While MCP itself is standardized, the way agentic coding tools connect to MCP servers is not; although the presenters provided setup instructions for the most common tools, this remained a source of confusion. Questions during the session centered mainly on when to use an MCP server, a skill, or both, and on the role of context management. The tasks were deliberately extensive: the aim was to get participants started during the session so that they could complete the exercises at their own pace afterwards. All materials are available on GitHub \cite{mcp-skill-repo1,mcp-skill-repo2,mcp-skill-repo3} and Indico \cite{hifis2026workshop}.

### Day 2: Sessions A3, A4, B3, B4

#### A3: AI Declaration Format and AI agent skills for Research Software Engineering

Approximately 20 participants attended this session on documenting AI contributions in the software development process. After an introduction to the AI Declaration Format \cite{aidecl}, participants created the required YAML files in their own repositories using both the command-line interface (CLI) and the web tool. The Research Software Engineering agent skills \cite{diblen2026rseng} were then introduced, and participants installed and tested them. The session concluded with a discussion of the vocabulary and options of the AI Declaration Format.

#### A4: Vibe Coding: A Useful Science Tool

> [!WARNING]
> **TODO:** This section needs to be written.

#### B3: Semantic Search using LLMs

> [!WARNING]
> **TODO:** This section needs to be written.

#### B3: Hands-on agentic coding for research software development: experiences and challenges

In this 45-minute session, participants received practical guidance on using agentic coding effectively as a research software engineer. Drawing on real-world examples from TIB (Leibniz Information Centre for Science and Technology), the session introduced various AI-related scholarly services developed at TIB. The main topics included:

* The evolving role of software developers in the age of AI
* The development of AI in software engineering from late 2022 to late 2025
* Practical setups for agentic coding
* An AI-assisted feature development workflow, from ideation to implementation
* Real-world applications of agentic coding at TIB

Regarding the agentic coding setup, the contributor discussed several key components, including coding agents (e.g.\ Claude, Codex, and OpenCode), CLI-based tools and IDE extensions, model selection, and effort settings. The use of parallel agents was recommended to improve productivity while individual agents process tasks. Suggested approaches included running multiple Claude sessions, using Git worktrees, and experimenting with different models.

The contributor also emphasized the importance of extensive Git usage for managing code changes and recommended retaining direct control over Git operations rather than delegating them to Claude.

The session also included a demonstration of an AI-assisted feature development workflow. The process covered the following stages: issue definition, brainstorming, mockup creation, planning, implementation, UI/UX evaluation, code review, and final commit and review.

> [!NOTE]
> **TODO:** Add one or two sentences about how participants did in the session. I did not attend this session, so I cannot comment on this.

#### B4: From Code Generation to Control: Engineering Reliable Software with AI

> [!WARNING]
> **TODO:** To be reviewed and completed by co-authors.

> [!WARNING]
> **TODO:** Citation keys are placeholders, add new citation entries to paper.bib and reference them in the text.

The 90-minute session was attended by approximately 15–20 participants, who engaged actively and raised numerous questions.

Based on the participants' backgrounds and experience levels reported in the pre-workshop survey, we designed two exercises, one for beginners and one for advanced participants; both are publicly available on GitHub \cite{TODO-exercises}.

The session was structured in three parts: a 10-minute introductory presentation, a 75-minute hands-on exercise in which participants applied the concepts presented, and a 5-minute wrap-up. The presentation was well received but took longer than planned (approximately 15–20 minutes), which reduced the time available for the exercise. The exercise was designed to fit within 75 minutes, assuming that participants would set up their development environment and software project before the workshop. Participants were reminded of this requirement by email two weeks in advance, verbally during the workshop kick-off on day 1, on the session pad \cite{gwdg2026b4pad}, and in the exercise instructions, which were also shared in advance.

Nevertheless, most participants had not completed the setup beforehand, which cost them at least 10 minutes. Consequently, most participants did not complete the exercise within the allotted time, as also reflected in the post-workshop survey (see Section TODO). Anticipating this, we provided solutions and explanations for both exercises so that participants could continue working independently after the session. For future workshops, we will provide more detailed setup instructions and allocate time for a guided setup at the beginning of the session.

Although the exercises were designed to be tool-agnostic, some steps, such as project planning, took longer than expected. Response times depend strongly on the chosen model and its reasoning effort. Future exercises should therefore include recommendations on suitable models and effort levels, and their timing should account for these differences.

Costs were not addressed during the session, as GWDG \cite{gwdg} provided participants with free access to Chat-AI \cite{gwdg2026chatai}, a service hosted on the Academic Cloud that offers a selection of models with different capabilities \cite{gwdg2026chataimodels}. Since token budgets in many research groups are limited, future workshops could include guidance on estimating and reducing the costs of AI-assisted development.

# Participant demographics and feedback

**Here we need a general summary.**

# Emerging best practices

- Back to the roots: 
  - Requirements engineering: Good specifications lead to better results
  - Software validation: Validation, both in terms of the technical and scientific validity, are key
  - Software verification: Verification ensures technical correctness - how to do if AI writes both code and tests?
- Providing structured and standardized content:
  - Structured prompts: Global and project-specific `agent.md` files and project-specific agent documentation (the latter maintained together with the code)
  - Structured procedures and procedural knowledge: Skills and MCP for task-specific instructions and tools, that are maintained (together with the code or in their own repo)
  - Use skills to harness your AI agents
  - Use clear, well structured, concise, and informative prompts
- Use planning, documenting the plan and maintaining the plan to keep the changes structured, preferably in small steps and on task
  - Don’t let the agent write long stretches of code, always little pieces to make sure to stay on the task (“vibe coding”, handing over complete control to agent)
  - Do not create slop: unnecessarily lengthy or complicated code 
- Maintaining RSE skills and understanding of the codebase:
  - Ask to have code explained and to give reasons why this implementation is better than others or what would be alternatives
  - Be ready to explain your implementation and why you did it like that
  - Keep your RSEngs well-trained around AI topics and coding
- Software security, maintainability and extensibility:
  - Ask to have code critically reviewed in aspects of correctness, tests, security, performance, reliability, maintainability, design, compatibility … and use new contexts for each review
  - Ask for test suggestions including edge cases, negative testing, mocking
  - Request suggestions for code improvements
  - Use meaningful names to help your agent understand your code better
  - Use version control and descriptive commit messages as checkpoints to track development progress and provide coding agents with context about the code history.
  - Use code documentation to help your agent understand the code and its purpose
  - Use code comments to help your agent understand the code and its purpose
  - Let the agent document all steps of the development process, including the reasoning behind decisions, to ensure reproducibility and transparency; this is also good for your own understanding and for future developers and for the agent itself, as it can use this information to continue the development process at a later time
  - Check software package dependencies, as the agent may have installed fake packages (package hallucinations \cite{arxiv250119012}, \cite{usenix-package-hallucinations}) with vulnerabilities or malicious code, or may have used outdated packages with known vulnerabilities
- Understand the limits of your agent:
  - Lack of context, coherence or relevance, context poisoning
  - Varying quality and accuracy depending on provider, model, agentic coding tool, provider settings and harness settings that you have no access to
  - Hallucinations: Makes up non-existing content or duplicates existing content
  - Limited creativity (only what is in training data, cutting-edge or non-standard procedures do not receive great suggestions)
  - Interpretability and explainability can be sometimes lacking
  - You still need to understand code and requirements to write code - and be good at it if you want to write good code
  - Check software licenses, as the agent may have used packages with incompatible licenses or may have violated license terms
- Research data protection:
  - Do not use sensitive data in prompts, as it is sent to the provider and may be used for training
  - Use local models or local agentic coding tools if you need to work with sensitive data
  - Consider using GWDG Academic Cloud service for AI coding, which is hosted in Germany and does not use the data for training
  - Use mock data or synthetic data for testing and debugging, if you need to work with sensitive data
- Transparency:
  - Use the AI Declaration Format within your project \cite{aidecl}

> [!NOTE]
> **Suggestion:** One way of structuring the best practices would be a table view. We should also number these, which makes each practice citable on its own.

| No | Practice | Level[^1] | Basis[^2] |
| -- | -- | -- | -- |
| BP1 | Review generated code as untrusted contributions | Individual | C, E |
| BP2 | Keep your RSEngs well trained around AI topics and coding| Institution | C |
| BP3 | Use skills to harness your AI agents | Individual | - |
| BP4 | Do not use sensitive data in prompts | Individual | C |
| BP5 | Use local models or local agentic coding tools if you need to work with sensitive data | Individual | C |
| BP6 | Consider using GWDG Academic Cloud service for AI coding and sensitive data handling | Institution | C |
| BP7 | Use mock data or synthetic data, if you need to work with sensitive data | Individual | C |
| BP8 | Let the agent document all steps of the development process | Project | C |
| BP9 | Use the AI Declaration Format within your project | Project | C, L |
| BP10 | Check software licenses, as the agent may have used packages with incompatible licenses or may have violated license terms | Project | C, E |


[^1]: We group the practices by the level at which they apply: 1) the individual researcher, 2) the project or team, and 3) the institution.

[^2]: We indicate the basis for each practice using three levels: (C) Consensus: broad agreement among participants in discussion, with no substantive objections recorded. (E) Experience: observed repeatedly during the hands-on exercises or reported by several participants from their own projects. (L) Literature: supported by published studies or established software-engineering guidance.

# Key outcomes and recommendations

In this workshop, we did not touch on agentic AI criticism and we are also deliberately not doing it in the report. There is much that can be said about training models on open-source repositories and then selling the result back to the community. However, we are faced with the paradigm shift introduced by agentic AI, especially in the knowledge-based domains that provided a lot of the training data. There is no way around this, and we somehow have to attain a responsible and sustainable way of incorporating these tools into research and research software engineering practices.

Therefore, we held this workshop in September and are now providing the summary for the broader community. One of the key outcomes are the best practice suggestions that emerged as an amalgamate of the community experiences, and that are here provided as a base for further development.

Another output are documents and teaching materials, that can be incorporated in future courses; and insights into how to teach this subject: A combination of theory and hands-on provides the necessary skills to use agentic AI.

A further strength of the workshop was that it brought together experts from different disciplines. Elle O'Brien, a lecturer, contributed her research on how scientists use AI in their programming practice. Ethicist Hermann Diebel-Fischer asked what the technology can do, and also what it means for us as human beings and what responsibilities follow from it. Consultant Tobias Schlauch raised awareness of the legal and licensing questions surrounding AI-generated code. Each brought a distinct perspective on generative AI, and together they shaped both the outcomes of the workshop and the content of this report.

The workshop also highlighted the importance of providing opportunities for continued community dialogue and knowledge exchange. Such platforms are particularly valuable given the ongoing discussions around establishing standardized approaches to the effective, responsible, and efficient use of AI.

The workshop also showed that there is still some divergence in how RSEs and researchers use these tools, however it is converging more and more towards Claude Code and general agentic use.

# Outlook and Future Initiatives

## Format of Future Events

Based on participant feedback and our own observations, we plan to repeat the workshop in a more interactive format, possibly extended to two full days. Hands-on exercises will get more time and more guidance through walkthroughs. Each hands-on block will end with a concrete outcome to share, such as a finding, a failure case or a point of disagreement.

Groups will be put together deliberately so that participants with different backgrounds, career stages and tool preferences work together, including during breaks. We also plan to give all groups a small set of shared, open-ended questions to discuss and report back on. This should help identify common challenges and strengthen the sense of community.

We will evaluate facilitation formats suited to this, such as:

- **Fishbowl discussions**: an open, rotating discussion circle in which participants can step in at any time
- **Structured debates**: groups argue for and against a given approach, then switch sides
- **1-2-4-All**: participants think alone, then discuss in pairs, then in groups of four, and finally share with the whole room

## Documenting Outcomes

Rotating note-takers will summarise each session and share the summaries with all participants. This builds a lasting record of the discussions and of practical insights.

## Maintaining Materials

The exercises and materials from this workshop will be reused and published. They will also be revised regularly, because tools and practices in agentic AI change quickly.

## Connecting with the Wider RSE Community

Similar initiatives are emerging in other RSE communities, for example in the Society of Research Software Engineering, US-RSE and Nordic-RSE. We aim to exchange experiences and materials with them rather than duplicate work.

## Activities of the AI4RSE Working Group

*[Briefly describe ongoing or planned activities, e.g. regular meetups, talks at deRSE conferences, shared guidelines, collections of best practices, and how others can join.]*

## Copy rights

One issue that needs clarification is the copyright of AI-generated code.

# Metadata

AI use in the preparation of the manuscript:
AI was used for proofreading and discussing concepts, and for the evaluation of the demographic and feedback data.

Competing interests

funding

acknowledgements

# Appendix

## Abstracts

### Keynote talks 
 
1. **The Ethical Dimensions of Employing AI-based Technologies** (Hermann Diebel-Fischer, ScaDS.AI Dresden/Leipzig and TU Dresden): Since generative AI has entered the stage, many things have changed.
This change, however, does not come for free. While using AI-based technologies for software development, coding, code review, and testing does seem to make these processes more efficient, we must bear in mind that outsourcing activities which formerly were done mainly by humans will affect important areas: trustworthiness, reliability, and responsibility. In my talk, I will discuss the ethics of relying on AI tools and the possible consequences that may arise from the employment of AI tools in software engineering.
2. **How are scientists adopting AI coding tools?** (Elle O’Brien, University of Michigan): Programming is essential to modern scientific research, yet most scientists report inadequate training for the software development their work demands. Generative AI tools capable of code generation may support scientific programmers, but user studies indicate risks of over-reliance, particularly among inexperienced users. We surveyed 868 scientists who program, examining adoption patterns, tool preferences, and factors associated with perceived productivity. Adoption is highest among students and less experienced programmers, with variation across fields. Scientific programmers overwhelmingly prefer general-purpose conversational interfaces like ChatGPT over developer-specific tools. Both inexperience and limited use of development practices (like testing, code review, and version control) are associated with greater perceived productivity—but these factors interact, suggesting formal practices may partially compensate for inexperience. The strongest predictor of perceived productivity is the number of lines of generated code typically accepted at once. These findings suggest scientific programmers using generative AI may gauge productivity by code generation rather than validation.
3. **Integrated Science Environments: Usability in HPC as the Final Frontier** (Lars Quentin, GWDG): Usability is a critical driver of productivity in high-performance computing (HPC). Yet, researchers frequently encounter steep learning curves, struggling with complex system architectures and the underlying computer science knowledge required to run domain-specific experiments. In this session, Prof. Kunkel will outline key strategies for enhancing
HPC usability and explore how artificial intelligence can streamline experiment orchestration and data analysis. Drawing inspiration from modern software development environments, Integrated Science Environments (ISEs) shift the focus toward researcher-centric design, empowering scientists to concentrate on their core questions rather than infrastructure. After an impulse presentation, we will discuss the future together. Join us to discover how the next generation of HPC tools is making advanced computing more accessible, intuitive, and impactful.
4. **Software rights in times of AI** (Tobias Schlauch, DLR): It is currently unclear who holds the rights to AI-generated code. What exactly does this mean for me if, for example, I use LLMs for code generation? And can I prepare for the time when this is finally clarified? In this talk, we will outline the current state of the debate surrounding the rights to AI-generated code, the additional challenges that exist, and the measures AI companies are taking to address them. Finally, we would like to discuss with you how we can currently use AI-generated code but also be prepared for when the debate reaches a conclusion.
5. **Insecure by design? A human-centric security perspective on AI-assisted software development** (Magdalena Glas): Generative artificial intelligence (AI) tools are increasingly used in software development, improving the efficiency of software developers. However, this adoption introduces notable security challenges. AI/generated code is not secure by default, as it is often based on large-scale training data that includes open-source code of varying quality and trustworthiness. Developers using these tools may be unaware of the associated risks or may place excessive trust in the security of the output. This talk outlines the key security risks associated with generative AI and offers human-centered strategies for mitigation. Since these risks arise not only from how generative AI models are built but also from how humans interact with them, we adopt a human-centric perspective. To this end, we provide recommendations for individuals, organizations, and educators to help harness the potential of generative AI in software development while effectively managing the associated security risks.


### Hands-on sessions

1. **[A1] Building Software by Talking to AI - and Making It Run Faster** (Jaison Lewis, Anja Gerbes, GWDG): This joint workshop brings together two complementary perspectives on AI-assisted software development: building software from scratch using natural language, and optimising existing code using LLM-powered performance analysis. The first session introduces complete beginners to agentic coding using Opencode and SAIA. Participants will learn to direct an AI agent using plain language, plan a project with a reasoning model, and leave with a fully structured project ready to build — no coding experience required. The second session introduces PASCIT (Performance Analysis and Source Code Instrumentation Toolsuite), a framework that uses LLMs to profile, instrument, and automatically optimise research software. Participants will analyse real computational kernels, generate and compare optimised code, and run closed-loop auto-optimisation with hardware performance counters — gaining measurable, empirically validated speedups within the session. Together, the two sessions cover the full arc of modern AI-assisted software work: from describing an idea in plain language and scaffolding a project, to profiling and optimising the code that results. Participants leave with practical experience of both workflows and a clear picture of how AI tools can support researchers and developers at every stage of the software lifecycle.
2. **[A2] Gemini as a Coding Assistant and Debugging Collaborator Using AMERH Framework** (Eman A. M. Amer): As Generative AI (GenAI) becomes increasingly integral to software development, instructional priorities should shift toward training students to use large language models (LLMs) as interactive tutors rather than solely as code generators. This workshop presents AMERH (Ask, Museful, Evaluate, React, and Chain/Refine), a structured framework grounded in Vygotsky’s Zone of Proximal Development (ZPD). The AMERH framework aims to enhance students' programming competencies and address issues arising from copy-paste practices that hinder critical thinking. The workshop positions learners as active participants in their educational process. I will introduce the AMERH Framework as a structured methodology for writing effective prompts, followed by a hands-on coding example that demonstrates how to leverage AMERH to learn programming, such as Python, and utilize AI as an assistant, debugger, and collaborator.
3. **[B1] Quality Assurance in the Age of AI** (Harald Mack, Tuyen Le, SSC): One promise implicit in the current AI hype cycle is that AI transforms tasks from requiring intent, expertise and skill into requiring only intent and a tool. However, experience in engineering tells us that under constraint intent is not enough, and that for all tools, a solid engineering approach is needed to ensure quality and reliability. With agentic AI rapidly becoming ubiquitous, the need for solid principles and workflows to verify and validate these systems. In science, this becomes especially important because it often deals with unique problems and previously unknown patterns and questions. This increases the stakes of AI failure, and thus the need for validation and verification (“are we building the right product” and “are we building the product right”). In this contribution, we will focus on verification, and identify a number of failure modes of AI in scientific contexts. We propose a set of approaches to quality assurance and verification to mitigate them, covering testing, architecture, documentation and auditability, and will work on them practically. Given the fast moving field, participants are invited to contribute their own experiences and approaches to quality assurance in the context of AI in science, aiming for an active exchange of ideas and best practices.   
4. **[B2] Hands-on MCP, SKILL.md and RAG: Enhancing AI agents** (Inga Ulusoy, Sára Veselá): Large language models (LLMs) are the foundation for AI agents, which constitute software systems with planning, reasoning and decision-making capabilities. By providing access to specialized resources, agents can be enhanced through MCPs (model-context protocol\cite{anthropic2024mcp}), skills\cite{agentskills2025} or RAG (retrieval-augmented generation\cite{lewis2020retrieval}). MCPs provide a standardized protocol to supplement AI agents with tools. Key principle of an MCP is the decoupling of tool providers - the MCP server - from the agent capabilities. This allows multiple MCPs to work together or supply a larger software system that is composed of AI agents. On the other hand, AI agents can be supplemented with skills. Skills are declared through SKILL.md files that allow a progressive disclosure of the agent's context. As such, skills provide additional resources to the AI agent as needed. In this hands-on session, we will show how to use MCPs and skills, and which technique serves which purpose. We will also show how this expands on RAG technology with examples.
5. **[A3] AI Declaration Format and AI agent skills for Research Software Engineering** (Faruk Diblen, eScience center): 
Generative AI is transforming Research Software Engineering , but it also introduces critical challenges for scientific integrity, reproducibility, and software sustainability. As open science policies and regulations like the EU AI Act evolve, transparently tracking the provenance of AI-generated code is shifting from a best practice to a strict requirement. In this 90-minute hands-on workshop, we will tackle AI transparency in research workflows using the AI Declaration Format\cite{aideclaration2026} - -a lightweight, machine-readable standard designed to document AI involvement directly within your codebase. We will also use a pack of AI coding agent skills\cite{diblen2026rseng} to maintain the AI declaration file.
What you will do:
- Understand the Stakes: Learn why AI provenance is critical for reproducible science and mitigating the "maintenance debt" of black-box code generation.
- Get Hands-On: Create, validate, and integrate your own AI declarations into a sample repository using the aidecl CLI tool and Web App.
- Shape the Standard: We are actively developing this framework! Throughout the session, we will collect your feedback and ask for your ideas on how to improve the current format and tooling to better serve the RSE community.
- install and use rseng-agent-skills, a pack of research software engineering skills your coding agent applies by itself, so the declaration is maintained automatically
- Both projects are in active development, and we would like to get your feedback.
6. **[A4] Vibe Coding: A Useful Science Tool** (Till Korten): A hands-on session on vibe coding and AI coding agents. It introduces coding agents that work largely autonomously to implement features, fix bugs, and write documentation. Topics include web-based coding workflows using GitHub issues and pull requests, best practices for prompting agents, writing maintainable code, and the strengths and limitations of coding agents for scientific software development.
7. **[B3] Semantic Search using LLMs** (Alexander Schlemmer, IndiScale): Searching semantic data management systems and knowledge graphs is a challenging endeavour. Prevalent semantic query languages like SPARQL are difficult to learn and therefore pose a high barrier to widespread adoption among non-technical users. Large language models  (LLMs) provide a promising way to enable researchers without advanced skills in SPARQL or other domain-specific search languages to perform specific data queries that can be used for subsequent analysis and automation. We have developed an LLM-based query interface for the open-source semantic data management system LinkAhead. Its main component is a translator that converts natural language into LinkAhead's domain-specific query language, CQL. The component can be used with a variety of open-source, open-weight, or proprietary LLMs. Hallucination risks are mitigated through a combination of constrained query generation and human-in-the-loop verification. A graphical interface enables users to inspect generated queries in a structured form before execution, reducing the likelihood of incorrect queries being sent to the LinkAhead backend. This workshop will introduce the design and architecture of the LLM-based translator. Furthermore, we will present validation results and discuss limitations.
7. **[B3] Hands-on agentic coding for research software development: experiences and challenges** (Allard Oelen, TIB):
In this session, we explore practical experiences with agentic coding in the context of research software development at the TIB - Leibniz Information Centre for Science and Technology. Through real-world examples, we demonstrate how agentic approaches support the full development lifecycle, from rapid prototyping to production-ready feature implementation. Topics include agents, agent instructions, MCPs, skills, etc. We will share our experiences regarding workflows, challenges, and best practices for integrating agentic coding into research-driven software projects. Finally, we will explore how the recent developments in agentic coding have already reshaped our workflows and are likely to do so even more in the future.
8. **[B4] From Code Generation to Control: Engineering Reliable Software with AI** (Edwin Carreno, Maxim Scheremetjew): AI-assisted development increases productivity by accelerating code generation; however, it introduces uncertainty in quality, control, and accountability, particularly as large volumes of generated artifacts exceed human capacity for effective review. Without principled integration, these risks can undermine software reliability. This hands-on session introduces a unified, constraint-driven and verification-oriented workflow for integrating AI across the Software Development Life Cycle, grounded in explicit separation of human-critical and AI-supported activities and in the principle that AI-generated artifacts must be validated against formalized requirements prior to integration. Participants will apply techniques for requirement-driven validation, traceability enforcement, and stage-wise verification, ensuring that human oversight governs critical decisions while AI supports generation. The session delivers a reproducible and systematic framework for leveraging AI while preserving reliability, accountability, and engineering rigor.

## Participant demographics

The participant demographics where mostly RSEngs from German higher education and research institutions (88), as well as two from the USA, two from the Netherlands, and one from Czech Republic. The participants from Germany came from all over the country, with a slight dominance of Göttingen and Jülich.

![img](../notebooks/participants_map.png)
Caption: Distribution of participants from Germany over the country.

Upon registration, participants were also asked to note their experience level, with the options "None", "Beginner", "Advanced", "Expert". 

| None | Beginner | Advanced | Expert |
| -- | -- | -- | -- |
| 12 | 37 | 39 | 5|

The experience level shows a fairly flat distribution, with an almost equal number of "Beginner" and "Advanced" level given.

Before the workshop, a survey was conducted with participants asking them to indicate the tools that they use for AI coding. The results are given in the figure below. Of the 52 respondents, roughly 2/3 already had a subscription. The respondents that have a subscription mostly use Claude Code, clearly dominating the responses with 20 users out of 36 responses. One user said that they did not have a subscription but stated they would use Codex, which is not available for free. Two respondents who had no subscription said they used OpenCode, which is available for free.

![img](../notebooks/coding_tools.png)
Caption: Use of coding tools among a subgroup of participants (52 answers in total). Most respondents already had access to a tool, with a preference for Claude Code.


## Participant interests
Upon registration, participants were asked to rate their interest in specific tracks. The results are shown in the tables below.

| Track day 1 | Votes |
| -- | -- |
| **B1** Quality Assurance in the Age of AI	| 35 |
| **B2** MCP, Skills and RAG for different applications	| 27 |
| **A1** Building Software by Talking to AI -and Making It Run Faster	| 22 | 
| **A2** Gemini as a Coding Assistant and Debugging Collaborator Using AMERH Framework | 4 |
| no preference given | 17 |
Caption: Of the 93 participants, 8 indicated more than one preferred session, so the votes sum to 105 without the abstantions.

| Track day 2 | Votes |
| -- | -- |
| **B4** From Code Generation to Control: Engineering Reliable Software with AI | 40 |
| **B3** Semantic Search using LLMs plus Hands-on agentic coding for research software development | 23 |
| **A3** AI Declaration Format | 15 |
| **A4** Vibe Coding: A Useful Science Tool | 8 |
| no preference given | 19 |
Caption: Of the 93 participants, 11 indicated more than one preferred session, so the votes sum to 105 without the abstantions.

The actual session participant numbers were not recorded during the event. Overall, the interest in the advanced topics was higher than in the beginner topics, also reflecting that there is a slight bias of the participants' experience level towards a higher level.

## Participant feedback
The participant feedback was overall very positive, however only 15 responses were obtained for day 1 and 18 responses for day 2.

### Day 1: Sessions A1, A2, B1, B2

On day one, each six of the respondents participated in sessions A1 and B2, and three in session B1. Mostly these were staff scientists or before their doctorate, with a background in computer science of natural sciences.

![img](../notebooks/feedback_who_day1.png)
Caption: Feedback form respondents background.

The overall feedback over these three sessions was predominantly positive, with the respondents agreeing that learning goals were clear, were well prepared and appropriate to the topic. The only slightly more negative rating is obtained for exercises achievable in the given amount of time. This was already apparent to most contributors from the beginning, and the materials were designed such that respondents can complete the exercises later in their own time - solutions were provided together with the exercises. Nevertheless, this is an aspect that cannot be overlooked.

![img](../notebooks/feedback_day1_likert.png)
Caption: Overall feedback on the sessions and materials of the 15 respondents.

Additional overall feedback was collected, asking for overall satisfaction with the session (very positive), almost all respondents recommending the course (except 1), and a good balance of theoretical and practical content. Most respondents have not used the tools or concepts before the session, and were confident that they would continue to use them. 

![img](../notebooks/feedback_day1_questions.png)
Caption: Additional feedback questions for day 1.

The survey respondents could also provide a free-text feedback. This mostly resulted in comments that there was not enough time (3) and that also social aspects should have been included (1). Respondents particularly liked the sample code and instructions, and that there was also space for people who are LLM skeptical or cautious. Respondents commented that their goals in participating in the sessions were achieved.

### Day 2: Sessions A3, A4, B3, B4

On day two, 11 of the respondents participated in session B4, three in A3,  and each one in sessions A4 and B3. Mostly these were staff scientists or before their doctorate, with a background in computer science of natural sciences, and other which was not further specified.

![img](../notebooks/feedback_who_day2.png)
Caption: Feedback form respondents background.

The overall feedback over these sessions was again  predominantly very positive. Again the only negative rating is obtained for exercises achievable in the given amount of time, and this time also for an alloted reasonable amount of time and sufficient guidance from the lecturers.

![img](../notebooks/feedback_day2_likert.png)
Caption: Overall feedback on the sessions and materials of the 18 respondents.

The additional overall feedback for overall satisfaction was again very positive, almost all respondents recommending the course (except 2), and a good balance of theoretical and practical content. Many respondents have not used the tools or concepts before the session, and were confident that they would continue to use them (13). 

![img](../notebooks/feedback_day2_questions.png)
Caption: Additional feedback questions for day 1.

In the free-text feedback, respondents noted that some more guidance with the materials would have helped, and more time with walkthroughs presenting the solutions. Respondents liked the teaching material and resources that were provided.