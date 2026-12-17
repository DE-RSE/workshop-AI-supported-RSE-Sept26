# Notes Sessions - Sebastian

## 22.09.2026 - Herman Diebel-Fischer, TU Dresden "The Ethical Dimensions of Employing AI-based Technologies"

- ethics = no rules per se or normative instance
  
  - normative ethics = moral propositions
  
  - meta ethics = cooncerned with truth/objectivity
  
  - descriptive ethics (his field) = understanding the bigger picture of a moral problem

- the adjective "ethical" should be explained -> tell exactly what you mean by that

- "values" -> exact values should be defined

- Responsibility
  
  - in non-legal context moderate settings in which multiple individuals interact
  
  - institutional frame:



```
           reason
             |
            \/
object -> subject <- in front of whom
            /\
            |
        criteria
        standards
```

=> criteria/standards have to be clear beforehand

- RSE are repsonsible for themsleves

- De-skilling problem
  
  - paper [Your Brain on ChatGPT by Kosmyna et al. MIT](https://collimateur.uqam.ca/wp-content/uploads/sites/11/2025/12/2506.08872v1_comp.pdf)

- dependency on technology

- community effort
  
  - resonsible for employment of software, consequences for society, and security-related problems

## 22.09.2026 - Eman A.M. Amer "Gemini as a Coding Assistant and Debugging Collaborator Using AMERH Framework"

    |-------------------->Ask<--------------------|
    |                      |                      |
    |                     \/                      |
    |                  Museful                    |
    |                      |                      |
    |                     \/                      |
    Refine <---------- Evaluate ------------> Chain
                          /\ 
                           |
                          \/
                         React



Q: Is it possible to use AMREH as skill A: Yes, but not tested yet



### Ask

- easy question will fail

### Museful

- Think about prompts
  
  - essential elements:
    
    - profession/persona -> role of the AI system
    
    - situation (context)
    
    - intent/goal
    
    - concepts (subjects)
    
    - audience (target group)
    
    - restrictions (constraints)
    
    - tasks (deliverables)
  
  - further advanced elements possible

### Evaluate

- write balanced prompts -> avoid biases, framing, one-sided questions

### React

- like or dislike to enhance the AI model - Reinforcement Learning from Human Feedback

### Chain/Refine

- length

- citations

- file format

- medium (e.g., podcast)

- tone

- output style

- geogrpahic location

- acessibility

==> not necessary to use all elements



## 22.09.2026 Elle O'Brien "How are scientists adopting AI coding tools?"

- research software development becomes stranger

- what changes due to AI for scientific coding:
  
  - 4 in 5 use AI
  
  - 72% program with AI sometimes (Study 2025)
    
    - 84% of them use general purpose chatbots instead of specified coding tools
    
    - in the last year chat-only scientists moved to an editor/terminal (16 of 41)
    
    - no specific loyality (to a vendor)

- few kinds of taks
  
  - data handling
  
  - visualization
  
  - debugging
  
  - mathematical/scientific computing
  
  - statistical analysis

- most frequent validation techniques
  
  - run the code (267x)
  
  - inspect code
  
  - read code
  
  - inspect visualization
  
  - only 14 use unit tests

- What changes with agents?
  
  - the more experienced the users are, the more actions agents take over

- possible depbts
  
  - cognitive debt
  
  - intent debt (e.g., unclear, why certain parts of code are there)

- contextual inquiry

- scientists, who use agents, create very much source code
  
  - commits will be reviewed by scientists
  
  - only curate the final diffs
  
  - read only specs (*.md-files)
  
  - package coide if ready as minimal, refactored form

- conventions very fragmented
  
  - reading granularity is very different
  
  - code/commits for agents or humans

- How might this effect RSE work?
  
  - collaborate with scientists, who don't use the same tools
  
  - decide as a team, what you make for agents and what you make for people

## 22.09.2026 Lars Quentin "Integrated Science Environments: Usability in HPC as the Final Frontier"

- usability problems for scientists (no coders)

- HPC = High Performance Computing
  
  - concerns many technical details (e.g., scheduling)
  
  - goal: hide the complexity

- Integrated Science Environment (ISE)
  
  - research-centric workspace
  
  - goal: unified interface

- Snakeflow
  
  - Open FDAM case study
  
  - tool for reproducability

- Data Management
  
  - HPC has different file systems (faster, parallel file system vs. slower backup system)
    
    - unclear for scientists
  
  - semantic storage -> data with meta-data

- Training
  
  - different toolings in different institutions
    
    - skill tree/certificates

- Towards AI desktop
  
  - [jupyter.hpc.gwdg.de](https://jupyter.hpc.gwdg.de) 
  
  - SAIA
  
  - Agentic Science Environment (AScE)

## 23.09.2026 Tobias Schlauch "Software Rights in Times of AI"

- copyright basics

- license basics
  
  - copyleft licenses -> causes frequent violation of licenses

- steps for distribution

- License Complicane Risk
  
  - distributor is responsible for license checking not the AI
  
  - use tools like AI Declaration Format or git-ai
  
  - establish safe defaults

- copyright protection of AI-generated code
  
  - only vibe-coding:
    
    - no copyright protection
  
  - process-guided approach
    
    - might receive copyright protection

- copyright and AI-created rewrites
  
  - chardet-library
    
    - reimplemented with Claude and licensed under MIT
  
  - Claw Caude
    
    - rewrite of Claude based on accidentially leaked internal code
    
    - Anthropic takedown repositories

## 23.09.2026 Magdalena Glas "Insecure by design? A human-centric security perspective on AI-assisted software development"

- very many easy security vulnearbilities

- AI not necessarily write <u>**secure**</u> code

- package hallucination
  
  - slopsquatting
  
  - write non-existing libraries as maleware

- no input checking

- vibe-coding deng et al. Understanding the (In)Security of vibe-coded applications
  
  - 91% of apps have at least one security vulnerability

- developers overestimate AI and underestimate their capability

- large amount of code that is hard-to-review in the same amount of time
- What to do?
  - prompt differently -> ask for secure code
  - review differently
  - teach coding differently
- Recommended reads
  - OWASP 
  - Empire of AI - Hao (Penguin Books)
  - Eva Wolfangel Vibe Coding: (Die Zeit)


