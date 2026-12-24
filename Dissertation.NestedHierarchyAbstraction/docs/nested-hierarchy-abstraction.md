# Nested Hierarchy Abstraction

**Download:** [PDF](https://raw.githubusercontent.com/mindattic/Dissertation.NestedHierarchyAbstraction/main/exports/Nested%20Hierarchy%20Abstraction.pdf) &middot; [Word](https://raw.githubusercontent.com/mindattic/Dissertation.NestedHierarchyAbstraction/main/exports/Nested%20Hierarchy%20Abstraction.docx)
### Vision Down, Build Up: A Plan-Driven Method with Agile Joints for a Visionary Directing Language-Model Agents

_by MindAttic_

## Abstract

Language-model agents can carry out well-specified software work, but a person directing many of them across many products risks either steering file by file or losing the thread. This dissertation defines Nested Hierarchy Abstraction (NHA), a method in which one human, the Visionary, owns a single written vision; agents write every product down whole as a hierarchy of maximally abstract outcomes, capabilities, behaviours and code changes; and the product is built from the leaves up, with every existing file accounted for against the plan. Its thesis is a hybrid: most of the work runs as a plan-driven cascade, pivoting to iterative work only at the joints between finished parts, built and proven last as *membranes*, and at changes the Visionary introduces. From 104 refinements recorded while building, eight principles are distilled, among them that claims are not evidence, that the joint is a first-class unit of work, and that a fix counts only once installed and observed. Two pre-registered evaluations on one portfolio of about one hundred repositories are reported as measured. Planning was **not viable** at its primary measurement (coverage 93.6 per cent against 95, one dependency cycle, two incidents unrecovered) and viable with conditions after repair through the method's own channel, pending the Visionary's sign-off. Building was **not viable** at its primary measurement of ten repositories: comb completeness (141 of 141 files), safety and inferred autonomy met their bars, while debt resolution (80 per cent against 90), membrane coverage (10 of 11) and pyramid order (two early closes against none) missed. A re-measure repaired coverage but found four early closes and remains not viable. A defect in the tool that installed the plan, since fixed, is offered as a post-hoc and partial explanation of the shortfall; it does not change the verdict. The dissertation then examines the shape of the hierarchy itself. Drawn as the Visionary drew it, the finished product is a Vision Pyramid whose parts are smaller pyramids: the structure, the contract between a parent and its children, and the process that plans each level down and builds it up are the same at every level, bounded below by the smallest unit of work, one task sized to one agent session, and above by one vision held by one Visionary. The dissertation argues that this bounded self-similarity is what lets one decomposition rule, one ticket schema and one recursive roll-up govern a whole portfolio; in the case it held at the levels measured, and whether it holds elsewhere is stated as a hypothesis. The study is one case, measured by the system it describes.

**Keywords:** large language models; LLM agents; multi-agent software development; software process; plan-driven development; agile development; hybrid development approaches; work breakdown structure; hierarchical decomposition; self-similarity; stepwise refinement; abstraction; technical debt; dependency graphs; human-in-the-loop; pre-registration; case study; design science

## Statement on Authorship and Method

This dissertation was written by language-model agents under the direction of the owner of the software portfolio it studies, who played the Visionary in the case it reports, by the method it describes. The owner supplied the question and the vision, asked for the revision that gave the manuscript its present form, and holds the final sign-off. An orchestrating agent wrote the specifications, the two pre-registrations and the agents' briefs; separate agent sessions wrote the chapters and took the measurements; and the measurements of Part II were taken by a read-only analyst agent working from the portfolio's ticket store and version history rather than from the orchestrating agent's own record. A later editorial pass, also carried out by agents, brought the text to a single academic register, completed the citations and moved every record identifier into Appendix B. Section 10.1 records what the record cannot show, including that every agent and the owner worked under one login and one version-control identity.

No source is cited as checked unless it was. Every cited work is recorded in the verification ledger (Appendix A) at the level at which it was read: full text, abstract or publisher page, or record located. Claims rest only on what was read at that level, and quotations appear only where the exact text was seen.

Every number about the case names its source. Part I's measures are in Appendix B and Part II's are summarised in Appendix C. The supplementary data sets S1 to S7, among them the build-up log kept unedited and cited by entry, are described in Appendix B, Section B.10, which also lists every record identifier, file and revision needed to reproduce a measurement. Citations of the form "(S1, L36)" refer to entry L36 of the build-up log; "(S3, B4)" refers to criterion B4 of the primary Part II measurement.

## Abbreviations and Terms

| Term | Meaning |
|---|---|
| NHA | Nested Hierarchy Abstraction, the method this dissertation defines |
| Visionary | The one human role: owns the vision and the decisions it does not settle (Section 3.2) |
| Orchestrating agent | The agent session that holds the plan between sessions and translates the vision into it |
| Building agent, assembly agent | Agents bound to an explicit scope that build leaves, and that build a container's membrane |
| Membrane | The story, one per container of two or more parts, that joins the parts and proves the joined flow (Section 4.4) |
| Comb, ledger | The step that accounts for every source file against the plan, and its record (Section 4.3) |
| Change intake | Stop, decompose, resume: the handling of a change the Visionary introduces mid-build (Section 4.6) |
| Wave | A layer of the dependency graph; every leaf in one wave can be built in parallel (Section 4.1) |
| Vision Pyramid | The finished product drawn as the Visionary conceives it: a whole built from parts that are themselves wholes built from parts, down to the smallest unit of work (Figure 1.1, Chapter 6) |
| Self-similarity | The repetition of one structure, one parent-child contract and one process at every level of the hierarchy, bounded by the task below and the vision above (Section 6.2) |
| C1–C7 | The seven pre-registered criteria of Part I (planning) |
| B1–B7 | The seven pre-registered criteria of Part II (building) |
| M1, M2 | Part I's first and second measurements |
| P1, P2 | Part II's pilot and primary measurements |
| R1–R104 | The numbered refinements of the build-up (S1) |
| DAG | Directed acyclic graph |
| HTN | Hierarchical task network |
| INVEST | Independent, Negotiable, Valuable, Estimable, Small, Testable (story criteria) |
| SPEC | A product's complete specification |
| WBS | Work breakdown structure |

## Chapter 1 — Introduction

### 1.1 The problem

Language-model agents can now read a codebase, file and close tickets, write and review commits and keep documentation current across many repositories at once. A single person can start dozens of them. What that person cannot easily do is keep them on one course. Each agent session begins with no memory of the last, does what its brief says rather than what its author meant, and works in parallel with others that may be changing the same files. In the portfolio studied here, sessions left to themselves opened their own paths: tickets accumulated that no longer described anything wanted, the same failure was filed many times over, products each built their own copy of a concern another product already owned, and specifications described products that the tickets no longer matched (Chapters 7 and 8). The person directing such a fleet is pulled in one of two directions: down to the ground, steering file by file, or away from it, losing the thread as the plans multiply.

The difficulty is old. The waterfall, the work breakdown structure, stepwise refinement, agile epics and stories, hybrid processes and hierarchical planning are all ways of keeping many hands working toward one end (Chapter 2). What is new is the workforce. Methods built for teams of people can rely on continuity, memory and a shared sense of purpose; an agent session retains only what is written down for it. We hypothesise that this difference is what makes those methods insufficient as they stand for a fleet of agents; the present study does not compare NHA with them. The question this dissertation addresses is what must be written down, in what form, and enforced by what tools, for such a fleet to build a large body of software from one person's vision while that person stays at the vision.

### 1.2 The method

The dissertation defines and evaluates a method for that purpose, **Nested Hierarchy Abstraction (NHA)**, summarised in its subtitle, *Vision Down, Build Up*. One human, the **Visionary**, owns a single written vision and the decisions it does not settle. From the vision down, every product is written down whole, as a complete specification mirrored in a hierarchy of epics (outcomes), features (capabilities), stories (behaviours) and tasks (code changes), each level as abstract as it can be and never naming the level below it, every shared concern owned by exactly one product, and the plan reasoned about (its design, its gaps, its completeness) before it is built on. From the leaves up, work units are built simplest first; every existing file is accounted for against the plan, and code that cannot be accounted for is filed as debt; leaves are built in dependency waves by agents bound to explicit scopes; and the joint between the finished parts of each container is built last, as its **membrane**, by an assembly agent that proves the joined flow with a recorded run before the container may close.

The method's central claim concerns the relation between those two directions. NHA is a plan-driven cascade for most of its length: the product is on paper before it is built, and the building follows the paper. It pivots to agile, iterative work at two places only: the joints between parts that neither the plan nor the coding flow had surfaced, which become membranes, and the changes the Visionary introduces during the build, which are placed against the vision, decomposed into the plan's own units and resumed from where the build left off (**change intake**). The method is designed so that neither pivot stops the cascade, because both are expressed in the plan's own terms and scheduled by the same dependency rule as everything else; of the two, only the membrane was measured (Section 4.6). Chapters 3 and 4 define the method; Chapter 5 states the principles its first application forced.

The method has one picture, drawn by the Visionary of the case (Figure 1.1). The finished product is a pyramid, the **Vision Pyramid**, and its parts are smaller pyramids: the Epic stands on features, each feature on stories, each story on tasks. The Visionary conceives the top; agents write it down level by level to the smallest unit of work, a task one agent can complete in one session; and the build runs the other way, so that the cumulative effort of the smallest tasks assembles the features, and the finished features assemble the Epic the Visionary conceived. The same relation holds between every parent and its children, so one set of rules governs every level. Chapter 6 examines that self-similarity: what repeats, where it stops, and what the method gains from it.

![The Vision Pyramid, the Visionary's sketch: one large triangle standing on three middle triangles, each standing on three small triangles.](../figures/vision-pyramid-00.png)

*Figure 1.1. The Vision Pyramid (the Visionary's sketch). Each parent spans its three children; height stands for abstraction, width for scope.*

### 1.3 Research questions

The dissertation asks four questions.

**RQ1 (planning).** Can a multi-product portfolio be written down from one vision as a nested hierarchy that meets checkable abstraction conditions, kept coherent by a fleet of agents, with the Visionary acting only at the source?

**RQ2 (building).** Can that plan then be built from its leaves up, with every file accounted for, the joints between parts built as membranes before their containers close, and the Visionary still acting only at the source?

**RQ3 (repair).** Where the method falls short of its own pre-registered bars, are the failures detectable and repairable through the method's own channel (a ticket worked by an agent), without the Visionary's hands?

**RQ4 (refinement).** What does applying the method force it to learn, and can those lessons be stated as general principles rather than as a list of local fixes?

RQ1 and RQ2 are answered by two pre-registered evaluations, each with criteria and a verdict rule fixed before any result was written (Chapter 7). RQ3 is answered by the repair-and-re-measure provisions of both pre-registrations. RQ4 is answered by the distillation in Chapter 5. The self-similarity of the hierarchy (Chapter 6) is not among the questions: it is an analysis of the method's own definitions, not a measured result.

### 1.4 The case

The method was developed and evaluated on one portfolio of about one hundred repositories of applications, games, game modifications, libraries, tools, hardware guides and manuscripts under one owner, worked almost entirely by language-model agents, with a single ticket database holding about 20,000 tickets (Section 7.2). The owner of the portfolio played the Visionary. A long-running agent session played the orchestrating agent; agent sessions it started played the building and assembly agents; and the measurements were taken by read-only analyst agents working from the ticket store and the version history.

Two evaluations were run. **Part I** (27 to 30 November 2026) tested planning: three passes rebuilt the portfolio's plan, the last of which applied the hierarchy, the single source and the dependency waves to all active repositories, and seven criteria (C1 to C7) measured coverage, abstraction, traversability, the Visionary's place, agent autonomy, safety and the reflexivity of this manuscript's own making. **Part II** (30 November to 1 December 2026) tested building: repositories were taken in order of complexity and combed, membraned, built and recorded, and six criteria with bars (B1 to B6) and one descriptive measure (B7) were taken on the first ten repositories built.

### 1.5 The answer in brief

The answers are stated here exactly as Chapter 8 reports them.

**Part I, planning.** At the first measurement the method was **not viable** under its pre-registered rule: coverage of the plan by its specifications was 93.6 per cent against a bar of 95, because specifications drifted behind a tree that other sessions kept extending; the dependency graph held one cycle that existed only when two levels of links were combined; and two safety incidents were not yet shown to be recovered. That is the primary result for planning. Every defect was then repaired through the method's own channel on the same day, and a second measurement, reported beside the first and never in its place, met six of the seven criteria, giving **viable with conditions**. The seventh, the reflexivity of this manuscript, is complete only with the Visionary's sign-off, which is still open.

**Part II, building.** At the primary measurement (P2) the method was **not viable** under its pre-registered rule. It met its bars for comb completeness (141 of 141 files accounted in all ten repositories), safety (no unrecovered incident in 63 commits) and autonomy (60 of 60 leaves, but by inference only, because the ticket store recorded no closer). It missed three: debt resolved (12 of 15, 80 per cent, against 90), membrane coverage (10 of 11 containers, against 100 per cent) and pyramid order (two containers closed before their membranes, against zero). A re-measure after repair, reported beside the first, repaired membrane coverage (11 of 11) but left debt unchanged and raised the pyramid-order count to four, because filing the missing membranes exposed two early roll-ups the missing membranes had masked. The verdict at the re-measure is still **not viable**.

The data point to three causes. One installer defect, an installer that reported success when it had failed to replace the running tool, left the roll-up guard and the recording of closers uninstalled while the record said they were in force; it has since been fixed and verified. The build-up's own log, written by the system measured, missed both membrane-coverage gaps, which only the independent measurement found. The three open debts wait on decisions that belong to the Visionary. Two questions of reading were delegated by the Visionary to the orchestrating agent and decided before the re-measure: the pyramid-order bar stays strict, so the early roll-ups remain misses and this sample can never meet it; and membrane coverage is read as it was at the pilot.

**What was met.** The unmet bars stand as reported, and neither verdict is revised here. Beside them, the evaluation records what was met: the comb accounted for every file in every repository of the sample; no safety incident was left unrecovered in Part II, nor in Part I once its repair was made; defects were found by reading code and by recorded joined runs that builds and tests had missed; and every repair the measurements called for went through the method's own channel, a ticket worked by an agent. Of these, autonomy rests on inference, and all of Part II rests on the ten simplest repositories (Section 1.7).

### 1.6 Contributions

The dissertation makes seven contributions.

1. **A definition of NHA as a method** (Chapters 3 and 4): its roles, artefacts, hierarchy conditions, plan passes and building procedure, stated independently of any particular ticket system or agent platform, so that it can be applied and tested elsewhere.
2. **A hybrid with a structural rule for where agility belongs** (Section 4.5): a plan-driven cascade with iterative work confined to two pivots, the membrane, which handles the joints the build surfaces, and change intake, which handles the changes the Visionary introduces, both scheduled by the plan's own dependency rule. The hybrid literature reports that practitioners commonly combine plan-driven and agile practice (Section 2.4.1); this dissertation proposes where in a plan the agile part goes. Only the membrane pivot was measured.
3. **Eight principles** (Chapter 5), distilled from 104 refinements recorded during the build-up, each with the failure it is meant to prevent and evidence from the case; they are drawn from one case and are untested beyond it: claims are not evidence; the joint is a first-class unit of work; proof is a recorded run of the behaviour claimed; scope binds agents, not priority; a fix counts only once installed and observed; the machine is part of the build; every concern has one owner, and work moves to it; and what only the Visionary can decide is routed, never guessed or forced.
4. **Two pre-registered evaluations on a real portfolio** (Chapters 7 and 8), with their unfavourable verdicts reported first and their causes traced in the data.
5. **Instruments** for the method's checks (a dependency-wave generator, a hierarchy lint, a code ledger, a membrane finder, a plan check and a roll-up guard), described in general terms in Chapter 4 and as implemented in Chapter 7.
6. **A methodological observation about self-measuring systems** (Sections 8.2 and 10.2): in this case, the record written by the system under study reported the failures it noticed and missed both membrane-coverage gaps, which only the independent measurement found; and repairing one criterion exposed misses in another that the first had masked. That the same holds for self-measuring systems generally is a hypothesis the present data do not test.
7. **The self-similarity of the hierarchy** (Chapter 6): an account of what repeats at every level of the Vision Pyramid (the structure, the contract between a parent and its children, and the process that plans each level down and builds it up), where the repetition stops (the task below, the vision above, the joint each level adds), why "fractal" fits only as an analogy, and the rules the method draws from it: recursive decomposition, one ticket schema for every level, and roll-up as a sum over children.

### 1.7 Limits, briefly

Chapter 10 sets out the threats to validity in full. Five shape how everything else should be read. This is one case: one Visionary, one portfolio, one family of models, over days. The orchestrating agent that ran the work is part of the system measured. Every agent and the Visionary shared one login, so the record cannot by itself separate an agent's action from the Visionary's, which is why autonomy is inferred. Accounting for files relies on version history and ticket references as well as on reading. And Part II's sample is the ten simplest repositories; the four largest products, pinned to the end of the build order, have not been reached. Both evaluations ran on one machine; running the method across many machines is outside this dissertation.

### 1.8 Structure of the dissertation

Chapter 2 reviews the work NHA inherits from: the waterfall and the work breakdown structure, stepwise refinement and levels of abstraction, agile and hybrid processes, hierarchical planning, language-model agents, the human's place in automated work and Conway's law. Chapters 3 and 4 define the method, planning down and building up. Chapter 5 states its principles. Chapter 6 examines the self-similarity of the hierarchy, the property the Vision Pyramid draws. Chapter 7 describes the case and the two pre-registered evaluation designs. Chapter 8 reports the results of both. Chapter 9 discusses what they show about the method's central claim, and Chapter 10 sets out the threats to validity. Chapter 11 concludes and states the remaining work. Appendix A is the source verification ledger; Appendix B holds the Part I measurement data; Appendix C summarises the Part II data and maps every refinement to the principle that absorbs it. The raw build-up log and the Part II measurement reports are supplementary data, cited by entry.

## Chapter 2 — Background

### 2.1 What this chapter has to establish

The method this dissertation defines, Nested Hierarchy Abstraction (NHA), makes four claims about how a single person can direct a fleet of language-model agents. The first is that work should be held as a nested hierarchy in which each level is as abstract as it can be: outcomes at the top, then capabilities, then behaviours, then pieces of code. The second is that the hierarchy should be planned from the top down, from one written vision (the single source), and built from the bottom up, in waves set by explicit dependencies. The third is that most of that building can proceed as a plan-driven cascade, with iterative, discovery-driven work confined to the joints between finished parts (the membranes). The fourth is that the human's place in such a system is at the source, as the Visionary who holds the vision and gives the sign-offs only a person can give, rather than as a developer working alongside the agents.

None of these ideas is new on its own. Hierarchical decomposition is one of the oldest ideas in software engineering and in artificial intelligence; agile practice has its epics and stories; the waterfall model has been criticised for decades, and practitioners commonly combine it with agile practice; and much of the recent literature on language-model agents concerns the decomposition of tasks. The purpose of this chapter is therefore not to claim novelty for the parts. It is to set out what each body of work says, so that later chapters can state which of its findings the method inherits, which it changes, and what it adds, and to set out the findings in the same literature that cut against the method. Six strands are reviewed: process models and the work breakdown structure (Section 2.2); stepwise refinement, levels of abstraction and modularity (Section 2.3); agile epics, features and stories, and the hybrid processes that combine agile and plan-driven practice (Section 2.4); hierarchical task network planning (Section 2.5); language-model agents and multi-agent software development (Section 2.6); and the place of the human in automated systems, together with Conway's law and the empirical work on it (Sections 2.7 and 2.8). Section 2.9 sets out what the method takes from each strand and where the strands count against it, and Section 2.10 states the gap.

A word on method. The manuscript follows the rule set out for this series of dissertations: no work is cited as if it had been checked unless it was. Each source below was opened in one of two research passes, the first of 30 November 2026 and the second of 11 December 2026, except Yan (2026), which was added on 23 December 2026, and the level at which it was verified (full text, the relevant sections, or only the abstract or publisher page) is recorded in the research notes for this chapter and, in consolidated form, in Appendix A. Where a claim rests only on an abstract, the text says so or confines itself to what an abstract can establish. Several standard works that would normally be cited here were not read, and are named as such in Section 2.10 rather than cited.

### 2.2 The waterfall and the work breakdown structure

#### 2.2.1 What Royce wrote

The word "waterfall" is commonly attached to a 1970 paper by Winston Royce, "Managing the development of large software systems", and to a sequence of phases in which requirements are fixed, then design, then code, then test, each completed before the next begins. Read in full, the paper says more than that, and what it says bears directly on this dissertation (Royce, 1970).

Royce begins from two steps, analysis and coding, which he says are all that is needed "if the effort is sufficiently small and if the final product is to be operated by those who built it". For larger systems he says an implementation plan keyed only to those two steps "is doomed to failure", and he adds requirements, design and testing steps around them. He then draws the cascade of phases, and the iteration he hopes for: each step iterating with "the preceding and succeeding steps but rarely with the more remote steps in the sequence", so that "the change process is scoped down to manageable limits". The sentence that follows the cascade diagram qualifies it: "I believe in this concept, but the implementation described above is risky and invites failure" (Royce, 1970). The reason he gives is that testing, which comes last, is "the first event for which timing, storage, input/output transfers, etc., are experienced as distinguished from analyzed"; when those phenomena fail to meet external constraints, "invariably a major redesign is required", and "the development process has returned to the origin" with up to a hundred-percent overrun.

Royce's remedy is not to abandon the sequence but to add five things to it. First, program design comes first: a preliminary design is made before analysis, "even at the risk of being wrong", and an overview document is written that is "understandable, informative and current", because "at least one person must have a deep understanding of the system which comes partially from having had to write an overview document". Second, the design is documented, and documented heavily: "the first rule of managing software development is ruthless enforcement of documentation requirements", and "during the early phase of software development the documentation is the specification and is the design". Third, the job is done twice, the first version being "the entire process done in miniature" so that questions which are otherwise "matters of judgment" can be "studied with precision". Fourth, testing is planned, controlled and monitored. Fifth, the customer is involved "in a formal way so that he has committed himself at earlier points before final delivery", because "to give the contractor free rein between requirement definition and operation is inviting trouble" (Royce, 1970).

Three features of this reading matter for what follows. The first is that the paper's central object is a document, written before the code, that states the whole system: Royce contrasts the thirty-page specification he would expect to control the procurement of a five-million-dollar hardware device with the far longer one he estimates is needed to control the same value of software. The paradigm studied here makes the same move in a different medium, requiring every repository to carry a complete written specification of the finished product before it is built. The second is that Royce locates the failure of the naive sequence in feedback that arrives too late, from the most remote step to the first, and his remedies are all ways of bringing that feedback forward. The third is that he places one person, the designer who writes the overview, at the point where the whole system is understood, and asks the customer to commit at defined points. The question this dissertation asks of a language-model fleet is a version of Royce's question: where must the human stand, and what must be written down, for a large system to be built without returning to the origin.

Boehm's spiral model, published eighteen years later, records the main objection to the document-heavy reading of that answer. "A primary source of difficulty with the waterfall model has been its emphasis on fully elaborated documents as completion criteria for early requirements and design phases"; that emphasis suits some classes of software, "such as compilers or secure operating systems", but "does not work well for many classes of software, particularly interactive end-user applications", where "document-driven standards have pushed many projects to write elaborate specifications of poorly understood user interfaces and decision support functions, followed by the design and development of large quantities of unusable code" (Boehm, 1988, section "Background on software process models"). Boehm's alternative is risk-driven rather than document-driven: "Great amounts of detail are not necessary unless the absence of such detail jeopardizes the project", and in his worked example a rethinking of requirements avoided rework that "would have been necessary if the detailed design ... had proceeded in a purely deductive, top-down fashion from the original ... requirements specification" (Boehm, 1988, section "Using the spiral model"). This is direct evidence against one element of the paradigm: a complete written specification of the finished product, produced before construction, is the practice Boehm identifies as a source of unusable code where the product is poorly understood. Whether a specification that agents write and revise cheaply escapes that objection is a question the present data address only indirectly (Section 8.1.1 reports how often the specifications changed).

#### 2.2.2 The work breakdown structure

A second tradition from large engineering projects organises work not by phase but by product. NASA's handbook on the work breakdown structure (WBS) defines it as "a product-oriented family tree that identifies the hardware, software, services, and all other deliverables required to achieve an end project objective", whose purpose is "to subdivide the project's work content into manageable segments to facilitate planning and control of cost, schedule, and technical content" (National Aeronautics and Space Administration [NASA], 2021, p. 9). The handbook says the WBS "identifies the total project work to be performed", including work done by contractors and partners (NASA, 2021, p. 9), and its procedure for building one starts at the top: "Create a parent or end product at the top of your list", then "subordinate major groupings", then "smaller groupings that have natural dividing points", and finally a translation of the functional groupings into a product structure (NASA, 2021, pp. 29–30). Among its examples are two that it lists, in its list of figures, as unsuitable: a "non-product, phase-oriented WBS" and a "functional/organizational oriented WBS" (NASA, 2021, list of figures).

The Government Accountability Office's cost-estimating guide states the same two properties as best practice and makes one of them arithmetic. "Establishing a product-oriented WBS is a best practice because it allows a program to track cost and schedule by defined deliverables" (U.S. Government Accountability Office [GAO], 2020, p. 56); "In a WBS, the sum of a parent's children must equal the parent", so that "each element is defined and related to only one work effort" (GAO, 2020, p. 58); and "there should not be WBS elements for various functional activities like design engineering, logistics, risk, or quality, because these efforts should be embedded in each activity" (GAO, 2020, p. 60, note 14). The same guide also says that the WBS "is initially set up when a program is established and becomes successively detailed over time as more information becomes known about the program" (GAO, 2020, p. 56). The guide therefore supports product orientation and complete coverage, but it describes the lower levels of a breakdown as elaborated progressively, not fixed at the outset.

Two properties of the WBS carry over directly into the rubric of Chapter 3. The first is coverage: the tree is meant to contain all of the work, so that finishing every leaf finishes the product, which the guide's rule that a parent equals the sum of its children makes exact. The second is orientation: the levels are organised around the product and its parts, not around the phases of the process or the departments of the organisation. A hierarchy whose top level is "design, build, test" is, in the handbook's terms, unsuitable, because its parts do not correspond to anything delivered. The paradigm's insistence that an epic name an outcome and not an activity, and its prohibition of "bucket" epics such as "cleanup" or "loose ends", apply the same judgement to a backlog. The guide's progressive elaboration is closer to the paradigm's practice below the epic level than to its aim of a complete specification at the outset, a tension Section 2.9 returns to.

### 2.3 Stepwise refinement and levels of abstraction

#### 2.3.1 Wirth: programming as a sequence of design decisions

Wirth's 1971 paper "Program development by stepwise refinement" describes programming as "a sequence of design decisions concerning the decomposition of tasks into subtasks and of data into data structures" (Wirth, 1971, p. 221). The program is "gradually developed in a sequence of refinement steps. In each step, one or several instructions of the given program are decomposed into more detailed instructions." The decomposition "terminates when all instructions are expressed in terms of an underlying computer or programming language", and "every refinement step implies some design decisions. It is important that these decision[s] be made explicit, and that the programmer be aware of the underlying criteria and of the existence of alternative solutions" (Wirth, 1971, p. 221).

The paradigm under study generalises this from the statements of one program to the work items of a portfolio. An epic is refined into features, a feature into stories, a story into tasks, and the refinement stops when each task is expressed in terms of the underlying "machine", which here is one agent session that can complete it in a single commit. Wirth's two conditions survive the generalisation. The refinement terminates at a level fixed by the executing machine, and each step embodies a design decision that should be explicit. In the paradigm, the explicit record of each decision is the specification document and its change log, and the "machine" whose facilities bound the refinement is an agent with a token budget.

#### 2.3.2 Dijkstra: levels that hide what lies below

Dijkstra's account of the THE multiprogramming system describes a system that "admits a strict hierarchical structure" (Dijkstra, 1968). At level 0 sits processor allocation; at level 1 the segment controller; at level 2 the message interpreter; at level 3 the buffering of input and output; at level 4 the user programs; and at level 5 the operator. Each level achieves an abstraction that every level above it relies on. Above level 0, "the number of processors actually shared is no longer relevant"; above level 1, "the actual storage pages hav[e] lost their identity, having disappeared from the picture"; above level 2, "it is as if each process had its private conversational console". The placement of each component is argued from what it needs: the message interpreter sits above the segment controller because its vocabulary is stored in segments.

Two parts of Dijkstra's account bear on this dissertation. The first is the principle that a level should not mention what lies below it: storage pages "disappear from the picture" above level 1. The abstraction rubric of Chapter 3 states the same condition for planning artefacts, requiring that a feature never name the files or classes its tasks will touch. The second is the way the system was verified. "Starting at level 0 the system has been tested, each time adding (a portion of) the next level only after the previous level has been thoroughly tested", and the hierarchy is what made this feasible: had the levels not been separated, "the number of 'relevant states' would have exploded to such a height that exhaustive testing would have been an illusion" (Dijkstra, 1968). The paradigm's reverse traversal, in which leaves are built and closed first and each container closes only when its last child does, applies the same discipline to construction rather than testing. Dijkstra draws the general lesson in his conclusions. A general-purpose mechanism cannot be tested on all possible cases, only on "a set of relevant test cases", and what is relevant "cannot be decided as long as one regards the mechanism as a black box". It therefore "seems the designer's responsibility to construct his mechanism in such a way — i.e. so highly structured — that at each stage of the testing procedure the number of relevant test cases is so small that he can try them all and that what is being tested is so perspicuous that it is clear that he has not overlooked a situation" (Dijkstra, 1968). The analogue for a hierarchy of work is a structure in which each container can be judged complete by inspecting a small number of children, each of which is itself small enough to be judged. That is what the paradigm's size bounds (two to six features per epic, one to six stories per feature) are meant to secure.

Two other remarks in the paper anticipate concerns of this dissertation. Among the three guiding principles the Eindhoven group set itself, the first was to "hold out against all pressure to incorporate such system expansions that would only result into a purely quantitative increase of the total amount of work to be done". The paradigm's preference for closing a ticket as "won't do" over building a feature no longer wanted, and its requirement that every new idea enter the written specification before it enters the queue, are versions of the same defence against scope that grows without anyone deciding it should. Dijkstra also records that "reprogramming on account of a change of specifications has been rare, a circumstance that must have contributed greatly to the feasibility" of the method. A stable specification, in other words, was a precondition of the bottom-up discipline working. The method's equivalent precondition is a vision document that changes rarely and deliberately, and Section 8.1.1 reports how often the specifications in the case study had to change.

Dijkstra's paper also describes the co-operating processes as a "harmonious society" whose co-operation "can be established by discrete reasoning" independently of how many processors carry it out. That is a precedent for the claim, stated in Chapter 4, that an explicit dependency structure lets an arbitrary number of agents build in parallel without changing what is built.

#### 2.3.3 Parnas: decomposition by hidden decisions

Parnas's 1972 paper is about the criteria for dividing a system into modules, and its conclusion cuts against a naive reading of stepwise refinement. Comparing two decompositions of the same small system, he concludes that "it is almost always incorrect to begin the decomposition of a system into modules on the basis of a flowchart", that is, on the steps of the processing. "We propose instead that one begins with a list of difficult design decisions or design decisions which are likely to change. Each module is then designed to hide such a decision from the others" (Parnas, 1972, p. 1058). The second decomposition, built on "information hiding", produces modules that "no longer correspond to steps in the processing" (Parnas, 1972, p. 1056). Parnas also notes that the information-hiding decomposition admits a program hierarchy "in the sense illustrated by Dijkstra", with each module placed on the level above the modules it requires (Parnas, 1972, p. 1057).

For a hierarchy of work, Parnas supplies the criterion for drawing boundaries. A feature boundary drawn around a phase ("write the code", "write the tests", "write the docs") is a flowchart decomposition; a boundary drawn around a capability that could change independently is an information-hiding decomposition. The paradigm's rule that there is "one owner per concern", under which a product never re-implements credentials, language-model access, logging or deployment and instead depends on the repository that owns that concern, applies Parnas's criterion across repositories: each platform repository hides one family of design decisions from every product that uses it.

Parnas's later account, with Clements and Weiss, of applying information hiding to a full-scale avionics program adds two points that bear on a hierarchy of work. It defines a module as "a work assignment for a programmer or programmer team", which makes the decomposition of the software and the decomposition of the work the same thing. And it reports that information hiding alone did not scale: with "25 or fewer modules careful inspection may suffice to make sure that nothing has been overlooked. With hundreds of modules we found that impossible", and "the use of information hiding could backfire". The remedy was a hierarchy: "the modules have been organized into a tree-structured hierarchy; each nonterminal node in the tree represents a module that is composed of the modules represented by its descendents", documented in a module guide, because the authors "had to find a way to work with small lists of modules so that we could prepare convincing arguments that each list was complete" (Parnas et al., 1985, Section II). This is the closest precedent found for the paradigm's combination of a tree of work, small sibling lists and a completeness argument at each node. It differs in being a design for one program, documented by its designers, rather than a plan for a portfolio maintained by agents.

### 2.4 Agile epics, features and stories

The agile movement is usually presented as a rejection of the waterfall, and in its principles it rejects heavy up-front documentation in favour of "working software" as "the primary measure of progress", and it holds that "Simplicity--the art of maximizing the amount of work not done--is essential" (Beck et al., 2001). Its practices nonetheless contain a hierarchy of work items that is close to the one examined here.

The user story is the base unit. A common template, in the wording of Mountain Goat Software's guidance, is "As a [type of user], I [need/want/am required] to [do something], so that [reason or benefit]", a sentence that is "a reminder to have a conversation"; an epic "is a large story", useful "when the team wants to remember an important capability before knowing all the details"; "as the epic gets closer to development, it should be split into smaller stories the team can finish" (Mountain Goat Software, n.d.). The same guidance warns that technical work such as "Create payment-token database table" is "probably a task", and that not everything should be forced into story form. Wake's INVEST acronym gives the qualities of a good story: independent, negotiable, valuable, estimable, small and testable. Independence means the stories should "not overlap in concept", and ideally can be scheduled "in any order"; Wake concedes that "we can't always achieve this" (Wake, 2003).

The Scrum Guide places the content of this hierarchy in the hands of one accountable person. The Product Owner "is accountable for maximizing the value of the product", which "includes: Developing and explicitly communicating the Product Goal; Creating and clearly communicating Product Backlog items; Ordering Product Backlog items; and, Ensuring that the Product Backlog is transparent, visible and understood". The Product Goal "is the long-term objective for the Scrum Team. They must fulfill (or abandon) one objective before taking on the next" (Schwaber & Sutherland, 2020, sections "Product Owner" and "Product Goal").

Three observations connect this practice to the paradigm. The first is that the agile hierarchy is defined largely by size: an epic is a large story, and a story is split when it is too big. The paradigm instead defines each level by the kind of thing it names (an outcome, a capability, a behaviour, a code change), which is closer to Dijkstra's levels than to a size scale. The second is that INVEST's "independent" and the paradigm's "disjoint siblings" are the same requirement, and Wake's concession that independence cannot always be achieved is answered in the paradigm by making the residual dependencies explicit as links, so that a scheduler can order them. The third is that the Product Owner's accountabilities, stating the goal and ordering the backlog while others do the work, closely match the role the method assigns to the Visionary. The difference is in who the "others" are, and in how much must therefore be written down. A human development team can carry the conversation that a story card is a reminder of. The paradigm takes as a premise that a fleet of agents, which start each session without memory of earlier sessions, cannot, so the conversation has to live in the written specification. That is one place where the paradigm sides with Royce against the agile preference for conversation over documents, and therefore one place where Boehm's objection to document-driven completion criteria (Section 2.2.1) applies to it.

#### 2.4.1 Between the waterfall and agile: hybrid processes

The opposition between plan-driven and agile development is sharper in argument than in practice. Boehm and Turner argued that both kinds of approach "have situation-dependent shortcomings" and that "the challenge is to balance the two approaches to take advantage of their strengths", proposing a risk-based way of deciding, project by project, how much of each to use (Boehm & Turner, 2003; abstract, read from a catalogue record). The surveys of the HELENA project, read in full for this chapter, report that the balance is struck routinely, and describe its usual shape. Kuhrmann et al. (2017, Section 1) define a hybrid approach as "any combination of agile and traditional (plan-driven or rich) approaches that an organizational unit adopts and customizes to its own context needs". From 69 participants they report "that most combinations follow a pattern in which a traditional process model serves as framework in which several fine-grained (agile) practices are plugged in", that hybrid approaches do not depend on company size or external triggers, and that they are "the results of a natural process evolution, which is mainly driven by experience, learning, and pragmatism" (Kuhrmann et al., 2017, abstract). An international survey with 732 data points found that "76.8% (562 out of 732) of the reported cases" used hybrid methods, and that "most hybrid methods evolve over time based on learning from past projects (78.5%)" rather than being designed (Klünder et al., 2019, Findings 1 and 4). A study of 1,467 data points found that hybrid use showed no dependence on company size or industry sector, that "eight base methods ... provide the frame for hybrid development methods", and that the practices that recur across them are long-established ones such as code review, coding standards and release planning (Tell et al., 2019, Findings 1 and 2, Section 5-B). A later study of 556 data points found that "only a small number of participants operate their projects in a purely traditional or agile manner (under 15%)", that "the selection of practices used has a stronger effect on the degree of agility of a given discipline" than the selection of methods, and concluded that "agility cannot be defined solely at the process level" (Kuhrmann et al., 2022, abstract and Finding 2).

These studies establish that hybrid development is the common case for human teams in the populations surveyed, and they say something about where the agile part tends to fall. The tendency they report is by project discipline: risk management and configuration management are implemented in a more traditional way, "while the activities around requirements engineering, implementation, integration, and testing tend to be implemented in a more agile fashion" (Kuhrmann et al., 2017, Section 4.5); in the later study most disciplines trend towards agile, with quality management, configuration management and transition and operation balanced and risk management trending towards traditional (Kuhrmann et al., 2022, Finding 1a). They also report that hybrids are mostly evolved from experience rather than constructed by rule, and that no method or practice "explicitly guarantee[s] or prevent[s] agility" (Kuhrmann et al., 2022, abstract). What the studies do not supply is a structural rule for where, in a plan's hierarchy, the agile work belongs, or a mechanism that keeps the iterative part from leaking back into the plan. NHA proposes one answer: the plan-driven frame holds everything above the leaves and the order of the leaves, and agile, iterative work is confined to one structurally defined place, the joint between sibling parts of one container, scheduled by the same dependency rule as everything else (Chapter 4, Section 4.5). That proposal places iteration at integration, which is consistent with the discipline-level tendency the surveys report; whether the confinement holds is part of what Chapter 8 reports. The surveys' finding that hybrids are evolved rather than designed counts, on its face, against a method that fixes the position of the agile part in advance; the present study, of one case, cannot settle which approach works better.

### 2.5 Hierarchical planning in artificial intelligence

Planning research reached hierarchical decomposition independently of software engineering. Sacerdoti's procedural net, presented at IJCAI in 1975, represents "a plan as a partial ordering of actions with respect to time"; by "avoiding premature commitments to a particular order for achieving subgoals", a problem solver "can deal easily and directly with problems that are otherwise very difficult to solve" (Sacerdoti, 1975, p. 206). The point, that plans are executed one step at a time but need not be represented as linear sequences, is the planning-theoretic form of the paradigm's distinction between the tree (what must be done) and the waves (an order in which it can be done, with everything not ordered left free to run in parallel).

Hierarchical task network (HTN) planning formalised the approach. In Erol, Hendler and Nau's formulation, a planning problem includes primitive tasks, whose effects are given by operators, and non-primitive tasks, for which "methods" give ways of decomposing them: "each method is a pair $m = (t, d)$, where $t$ is a task and $d$ is a task network. It says one way to achieve $t$ is to perform the tasks specified in the network $d$", subject to constraints on ordering and variable bindings (Erol et al., 1994). Planning proceeds by repeatedly replacing non-primitive tasks with the networks their methods give until only primitive tasks remain. The authors note that "compound tasks provide an abstract representation for sets of primitive task networks, similar to the way non-terminal symbols provide an abstract representation for sets of strings in context-free grammars" (Erol et al., 1994).

Their complexity results matter for this dissertation. HTN planning is more expressive than planning with STRIPS-style operators, and it is undecidable "even if no variables are allowed, as long as there is the possibility that a task network can contain two non-primitive tasks without specifying the order in which they must be performed" (Erol et al., 1994). The conclusion is direct: "handling interactions among non-primitive tasks is the most difficult part of HTN planning. In particular, if subtasks in the expansions for different tasks can be interleaved, then planning is undecidable" (Erol et al., 1994). A backlog is not an HTN planning problem, and nothing in this dissertation depends on that formal result applying to it. The result does give a precise reason why the paradigm's rubric treats overlap between sibling features as a defect rather than a matter of taste. When the expansions of two containers share or interleave subtasks, the structure loses the property that makes it tractable. The rubric's remedy, assigning shared work to one owner and expressing the other's need as an explicit dependency, restores a structure in which interactions between containers are confined to stated links.

### 2.6 Language-model agents and multi-agent software development

#### 2.6.1 Agents that plan and act

The current generation of language-model agents rests on a small number of ideas. ReAct interleaves "reasoning traces and task-specific actions", so that "reasoning traces help the model induce, track, and update action plans as well as handle exceptions, while actions allow it to interface with and gather additional information from external sources" (Yao et al., 2023, abstract). Plan-and-Solve prompting addresses "missing-step errors" in zero-shot reasoning by "first, devising a plan to divide the entire task into smaller subtasks, and then carrying out the subtasks according to the plan" (Wang et al., 2023, abstract). HuggingGPT uses a language model as "a controller" that conducts "task planning when receiving a user request", selects models for each subtask, executes them and summarises the results (Shen et al., 2023, abstract). In each case decomposition happens inside a single episode: the plan is generated for the task at hand, used, and discarded.

The literature applying these models to software engineering has grown quickly enough to need surveys of surveys. A systematic review of 395 papers up to January 2024 catalogues the tasks to which models had been applied and the methods used to evaluate them (Hou et al., 2024, abstract). A survey of the field and its open problems reports applications "right across the spectrum of Software Engineering activities", warns that the same emergent properties "pose significant technical challenges; we need techniques that can reliably weed out incorrect solutions, such as hallucinations", and concludes that "hybrid techniques (traditional SE plus LLMs)" have a pivotal role (Fan et al., 2023, abstract). A survey restricted to agents collects 124 papers and classifies them from a software-engineering and an agent perspective (Liu et al., 2026, abstract), and a review of multi-agent systems in software engineering maps their applications across the stages of the development life cycle and sets out a research agenda towards "fully autonomous, scalable, and trustworthy" multi-agent systems (He et al., 2025, abstract). These surveys were read at the level of their abstracts; they are cited here for the scope of the field, not for any finding about decomposition.

#### 2.6.2 Agent teams that develop software

Several systems apply multi-agent decomposition to software development explicitly. MetaGPT "encodes Standardized Operating Procedures (SOPs) into prompt sequences", assigning "diverse roles to various agents" in "an assembly line paradigm", "breaking down complex tasks into subtasks involving many agents working together"; it motivates this by the "logic inconsistencies due to cascading hallucinations caused by naively chaining LLMs" (Hong et al., 2024, abstract). ChatDev is more explicit still about its lineage. Its authors write that "ChatDev thus adopts the core principles of the waterfall model, using a chat chain … with sequential phases …, each comprising sequential subtasks", segmenting development into "three sequential phases: design, coding, and testing", with coding divided into writing and completion and testing into code review and system testing; in each subtask two agents take the roles of instructor and assistant (Qian et al., 2024, Section 3.1). AgentCoder divides code generation among a programmer agent, a test designer agent and a test executor agent, the programmer refining its code "based on the test executor agent's feedback" (Huang et al., 2023, abstract). AutoGen provides a general framework in which "multiple agents … can converse with each other to accomplish tasks", in modes that combine "LLMs, human inputs, and tools" (Wu et al., 2023, abstract).

These systems demonstrate that language-model agents can be organised into roles and phases, and their authors report that doing so reduces the incoherence of naive chaining. They also share a set of boundaries that define the territory this dissertation explores. Each organises a single development run toward a single requested program. Each decomposes by phase or role, which is the decomposition NASA's handbook calls unsuitable for a work breakdown and Parnas argued against for modules, rather than by product capability. And in each the decomposition is created and consumed within the run, rather than persisting as a maintained structure that a human edits over months and that many independent runs draw work from.

The evidence on whether multi-agent organisation pays is mixed, and some of it counts against the approach. An analysis of more than 1,600 annotated traces from seven multi-agent frameworks opens by observing that "their performance gains on popular benchmarks are often minimal" (Cemri et al., 2025, abstract). Its taxonomy of fourteen failure modes groups them under system design, inter-agent misalignment and task verification; among the most prevalent in the 1,642 traces analysed are step repetition (15.7 per cent), a mismatch between an agent's reasoning and its action (13.2 per cent), not recognising when a task is complete (12.4 per cent) and failing to follow the task specification (11.8 per cent) (Cemri et al., 2025, Section 4 and Figure 1). The authors attribute many failures to "flaws in pre-execution design choices regarding system architecture, prompt instructions, or state management", and argue that "good MAS design requires organizational understanding", reporting improvements of up to 15.6 per cent from workflow and prompt changes with the same underlying model (Cemri et al., 2025, Sections 4 and 5.3). That finding cuts both ways for this dissertation. It supports the premise that the structure in which agents work matters as much as the agents; it also records that the failures NHA is most exposed to, agents departing from a written specification and misjudging when a task is complete, are among the commonest. A second line of evidence questions agent scaffolding itself: Agentless, "a simplistic three-phase process of localization, repair, and patch validation" in which the model does not choose its next action, resolved 32.00 per cent of SWE-bench Lite at a reported cost of $0.70, which its authors report as both the highest performance and a low cost "compared with all existing open-source software agents" at the time (Xia et al., 2024, abstract). A fixed, plan-driven pipeline outperforming autonomous agents on single issues is consistent with the paradigm's preference for a plan-driven cascade, but it is equally a reminder that elaborate agent organisation has not been shown to be necessary.

#### 2.6.3 Agents on real repositories

SWE-bench moved evaluation from generated toy programs to "2,294 software engineering problems drawn from real GitHub issues and corresponding pull requests across 12 popular Python repositories", where resolving an issue "frequently requires understanding and coordinating changes across multiple functions, classes, and even files simultaneously"; at publication the best model resolved 1.96% of the issues when it had to find the relevant files itself (Jimenez et al., 2024). SWE-agent showed that the interface given to the agent matters, with "a custom agent-computer interface" raising the resolution rate on SWE-bench to 12.5% (Yang et al., 2024, abstract).

Studies of agents' contributions to real projects, outside benchmarks, have begun to appear and give a mixed picture. A study of 567 pull requests generated with one agentic coding tool across 157 open-source projects found that "83.8% of these agent-assisted PRs are eventually accepted and merged by project maintainers", that 54.9 per cent of those merged were integrated without further modification, and that the rest needed human revision, "especially for bug fixes, documentation, and adherence to project-specific standards" (Watanabe et al., 2026, abstract). A dataset of more than 456,000 pull requests by five agents across 61,000 repositories reports, by contrast, that agents' pull requests "are accepted less frequently" than humans', and that the faster submissions they enable are "structurally simpler" by code-complexity measures (Li et al., 2025, abstract). A randomised controlled trial with 16 experienced open-source developers completing 246 tasks in mature projects found that allowing AI tools "actually increases completion time by 19%", although the developers had forecast a 24 per cent reduction and afterwards estimated a 20 per cent reduction (Becker et al., 2025, abstract). The last finding bears on the method of this dissertation as much as on its subject: practitioners' own estimates of the effect of AI assistance were wrong in sign, which is a reason to treat any self-report from the case study with caution and to prefer the measured quantities reported in Chapter 8.

This line of work treats the unit of agent work as one issue or one pull request in one repository. The paradigm studied here takes that unit for granted, since its leaf task is roughly an issue-sized change landed as one commit, and asks a different question: how a very large number of such units, across many repositories, are to be generated, kept coherent with one another and with a single vision, and ordered so that they can be worked asynchronously. Neither SWE-bench, nor the field studies above, nor the multi-agent frameworks of Section 2.6.2 addresses where the issues come from or what keeps a portfolio of them consistent.

### 2.7 The human's place

Royce's fifth step, involving the customer formally at defined points, and the Scrum Product Owner's accountability for the goal and the ordering of the backlog, are two answers to the question of where a non-developer belongs in development. The literature on human-centred artificial intelligence offers a third framing. Shneiderman argues that "well-designed technologies that offer high levels of human control and high levels of computer automation can increase human performance", and his framework aims to clarify "how to (1) design for high levels of human control and high levels of computer automation", "(2) understand the situations in which full human control or full computer control are necessary, and (3) avoid the dangers of excessive human control or excessive computer control" (Shneiderman, 2020, abstract). The central move is to treat control and automation as two dimensions rather than opposite ends of one scale.

The older literature on automation records why that combination is hard to achieve. Bainbridge's account of process control observes that "the designer who tries to eliminate the operator still leaves the operator to do the tasks which the designer cannot think how to automate", so that the operator "can be left with an arbitrary collection of tasks" (Bainbridge, 1983, p. 775). Monitoring is the hardest of them: "it is impossible for even a highly motivated human being to maintain effective visual attention towards a source of information on which very little happens, for more than about half an hour", so "it is humanly impossible to carry out the basic function of monitoring for unlikely abnormalities" (Bainbridge, 1983, p. 776). And "if the human operator must monitor the details of computer decision making then, ironically, it is necessary for the computer to make these decisions using methods and criteria, and at a rate, which the operator can follow"; otherwise the operator "will be unable to trace back through the system's decision sequence" (Bainbridge, 1983, p. 777). Her final irony is that "it is the most successful automated systems, with rare need for manual intervention, which may need the greatest investment in human operator training" (Bainbridge, 1983, p. 777).

A recent experiment measures how well a person's approval works as a limit on an agent. Yan (2026) had 113 people without professional software backgrounds supervise a scripted agent through a simulated day of 18 actions, 7 of which went beyond the assigned task. Participants who decided on every action blocked 59.6 per cent of the overreaching actions, those asked only about the actions a model escalated (which included all 7) blocked 53.9 per cent, and those who first wrote standing rules blocked 39.6 per cent (Yan, 2026, p. 5 and Table 3). Standing rules blocked 20.1 percentage points less than per-action approval (95% CI [8.1, 32.1]); their difference from model review was not reliable after correction (Yan, 2026, p. 8). Most of the rules settled nothing in advance: 114 of 140 said "ask", and 133 of the 148 overreaching actions that ran under standing rules had been approved by the participant when asked (Yan, 2026, pp. 8–9). Participants reported high control in all three designs, and the author concludes that "feeling in control therefore did not mean that the system provided stronger protection" (Yan, 2026, p. 10). The study is a preprint of one scripted day with no real consequences; its analysis of how approvals were given is exploratory, and part of the standing-rules group was recruited after random assignment had ended, although the result was similar without them (Yan, 2026, pp. 6, 11, 12). It concerns everyday tasks and sets aside developers who use coding agents (Yan, 2026, p. 1), so its transfer to a person directing software work is a hypothesis.

The paradigm can be read as a specific proposal about where on Shneiderman's two dimensions a software studio should sit. Automation is high at every level below the source: agents decompose, plan, write, verify and close the work. Control is concentrated at the source rather than spread through the work: the Visionary writes and revises the vision, orders the milestones, and gives the sign-offs, purchases and account actions that only a person can. Bainbridge's analysis supplies the strongest argument against that arrangement found in this review. A Visionary who signs off milestones but does not follow the agents' work is in the position of her monitoring operator: the role leaves the person the tasks that could not be automated, depends on attention to events that are rare, and works only if the system's decisions are presented at a rate and in a form the person can follow. Yan's result adds a second doubt, if it transfers: a sign-off that is asked for and given may still pass work that goes beyond what was asked. Whether concentration at the source still amounts to high control, or whether it relocates the human to a position from which drift below goes unseen, is the empirical question that criteria C4 and C5 of the first pre-registration and B5 of the second (Chapter 7) are designed to test.

### 2.8 Conway's law

Conway's 1968 paper makes the strongest claim about structure among the works reviewed here. "The basic thesis of this article is that organizations which design systems (in the broad sense used here) are constrained to produce designs which are copies of the communication structures of these organizations" (Conway, 1968). He describes the relationship as a homomorphism, "from the linear graph of a system to the linear graph of its design organization", and draws a management criterion from it: "a design effort should be organized according to the need for communication". He adds that because "the design which occurs first is almost never the best possible, the prevailing system concept may need to change", so that "flexibility of organization is important to effective design".

The empirical work on the thesis, under the name of the mirroring hypothesis, supports it in some settings and not in others. A matched-pair comparison of commercial and open-source products that perform the same function found "strong evidence to support the mirroring hypothesis": in every pair, "the product developed by the loosely-coupled organization is significantly more modular than the product from the tightly-coupled organization" (MacCormack et al., 2012, abstract). A review of 142 empirical studies found that industry and firm studies "indicate that mirroring is a prevalent pattern but not universal", that firms can deliberately "break the mirror", and that "studies of open collaborative projects, most of which focused on software, were not supportive of the hypothesis"; its authors argue "that digital technologies make possible new modes of coordination that enable groups to deviate from classical mirroring as seen in firms" (Colfer & Baldwin, 2016, p. 709). A case study of a software project split across sites found integration to be the most difficult part, with coordination problems "greatly exaggerated across sites, largely because of the breakdown of informal communication channels"; its authors conclude that multi-site development "can benefit to some extent from stable plans, processes, and specifications", but that "the inherently unpredictable aspects of projects ... require communication channels that can be invoked spontaneously" (Herbsleb & Grinter, 1999, p. 85), because "designs never exhibit perfect modularity" and "informal communication will be essential to maintain project coordination" (Herbsleb & Grinter, 1999, p. 94).

For an organisation made of agents the thesis can be read in either direction. We hypothesise that if agents communicate only through the ticket tree and the written specifications, the system they build will tend to mirror that tree, so that the structure of the tree is a design decision about the product, not merely a scheduling aid. On that hypothesis, the paradigm's insistence that the hierarchy be organised around outcomes and capabilities, and that every platform concern have exactly one owning repository, follows from Conway's thesis; a tree organised around phases, or around whichever agent happened to file a ticket, would produce a system organised the same way. The evidence just reviewed qualifies the hypothesis in two ways. Colfer and Baldwin's finding that digitally coordinated open projects often do not mirror suggests that an organisation whose coordination is entirely digital may not follow the classical pattern at all; and Herbsleb and Grinter's finding that written plans and specifications did not remove the need for spontaneous communication at integration counts against a design in which written specifications are the agents' only channel. The paradigm's membranes, where iterative work at the joints between parts is permitted, can be read as a response to the second finding; whether they suffice is not something this chapter can establish. Conway's remark about flexibility also bears on the paradigm. We hypothesise that an organisation of agents can be restructured at lower cost than a human one, which would lower the cost that made his recommendation hard to follow; the same property would let it drift into a new structure without anyone deciding that it should. Neither part of that hypothesis is measured in this study.

### 2.9 What the method inherits

Table 2.1 sets the strands side by side, so that each element of NHA in the right-hand column can be traced to an idea in the middle column rather than presented as an invention. Chapters 3 and 4 state each element formally.

| Strand | Idea taken from the source | Element of NHA |
|---|---|---|
| Royce (1970) | The whole system written down before it is built; one person who understands the whole; the customer committed at defined points | The complete specification of every product; the Visionary at the source, signing off milestones |
| NASA (2021); GAO (2020) | A product-oriented tree that holds all of the work, each parent equal to the sum of its children; phase-oriented and functional trees are unsuitable | Covering; epics named for outcomes, not activities; no bucket epics |
| Wirth (1971) | Refinement in steps, each an explicit design decision, ending at the facilities of the machine | Epic to feature to story to task, ending at a change one agent session can land in one commit; the specification's change log as the record of decisions |
| Dijkstra (1968) | Levels that hide what lies below; verification from level 0 upward; resistance to merely quantitative expansion | The vocabulary condition; building from the leaves up, tier by tier; won't-do as the default for unwanted work |
| Parnas (1972); Parnas et al. (1985) | Boundaries drawn around hidden design decisions, not processing steps; a module as a work assignment; a tree of modules with small lists that can be argued complete | One owner per shared concern; features as capabilities that change independently; bounded sibling counts |
| Agile practice (Beck et al., 2001; Wake, 2003; Schwaber & Sutherland, 2020; Mountain Goat Software, n.d.) | The story as a user-visible behaviour; independent stories; one accountable owner of the goal and its ordering; working software as the measure of progress | Stories with acceptance; disjoint siblings with residual dependencies made explicit; the Visionary's role; the membrane's recorded run |
| Hybrid processes (Boehm & Turner, 2003; Kuhrmann et al., 2017; Klünder et al., 2019; Tell et al., 2019; Kuhrmann et al., 2022) | Plan-driven and agile practice combined, usually as a plan-driven frame with agile practice inside | A plan-driven cascade with agile work confined to the joints |
| HTN planning (Sacerdoti, 1975; Erol et al., 1994) | Plans as partial orders; decomposition by methods; interactions between non-primitive tasks as the source of difficulty | The tree as what must be done and the waves as one admissible order; overlap between containers treated as a defect; interactions placed in membranes |
| Technical debt and traceability (Cunningham, 1992; Kruchten et al., 2012; Gotel & Finkelstein, 1994) | Unconsolidated code as debt that must be repaid; following a requirement through refinement and iteration | The comb, which makes debt enumerable; the membrane's run as a trace from a container's acceptance to evidence |
| Agent literature (Section 2.6) | Agents that plan and act; roles and phases for development; issue-sized units of agent work; failures traced to organisational design | Leaves sized to one agent session; but decomposition by product, persisting across runs and work units |
| Shneiderman (2020) | Human control and automation as two dimensions, not one | High automation below the source, human control concentrated at it |
| Conway (1968) | Systems mirror the communication structure of the organisation that builds them | Agents bound to scopes and communicating through the tree and handoffs; one written vision shared by every agent |

The table also shows where NHA departs from its sources. It departs from the agile strand in requiring the conversation behind each story to be written down, because the "team" does not remember. It departs from ChatDev and MetaGPT in decomposing by product rather than by phase or role. It departs from the hybrid practice the surveys describe in placing the agile part at a structurally defined point, the joint, rather than leaving the mix to evolve in each team. And it departs from Royce in one respect. Royce's specification was written by people for people, at a cost large enough that he had to argue for it. Here the specification is written largely by agents, from the Visionary's vision and the existing code. We hypothesise that this lowers the cost enough for the whole product to be put on paper at the outset; whether it also removes the problems that made the naive waterfall fail is one of the questions the evaluation is meant to inform.

Several of the sources reviewed count against the method, and they carry the same weight as those it draws on. Boehm (1988) identifies fully elaborated documents as completion criteria for early phases as a primary difficulty of the waterfall, and the GAO guide (2020) describes a breakdown that is detailed progressively rather than fixed in advance; both bear on the paradigm's complete specification at the outset. The hybrid surveys find that working mixes of plan-driven and agile practice are mostly evolved from experience rather than designed, which counts against fixing the place of the agile part by rule. The multi-agent evidence finds that gains from organising agents are often small and that departure from specification is among the commonest failures (Cemri et al., 2025), and that a fixed pipeline without autonomous agents did better on single issues than the open-source agents it was compared with (Xia et al., 2024). The field studies of agent contributions disagree about how often they are accepted (Li et al., 2025; Watanabe et al., 2026), and the one randomised trial found experienced developers slower with AI assistance than without it (Becker et al., 2025). Bainbridge (1983) explains why a human placed at a distance from automated work may be unable to detect its failures; Yan (2026) finds that people asked to approve an agent's actions let through a large share of those outside the task, whichever of three permission designs they used; and the mirroring literature (Colfer & Baldwin, 2016; Herbsleb & Grinter, 1999) questions both whether a digitally coordinated organisation mirrors its communication structure and whether written specifications can be its only channel.

### 2.10 The gap

The literature reviewed above supplies most of the parts of NHA. The waterfall, read as Royce wrote it, supplies the written specification of the whole system and one person where the whole is understood. The work breakdown structure supplies coverage and product orientation. Wirth, Dijkstra and Parnas supply refinement to the facilities of the executing machine, levels that hide what is below them, verification from the bottom up, the criterion for drawing boundaries, and, in Parnas's later work, a tree of work assignments kept small enough at each node to be argued complete. Agile practice supplies the story, independent siblings and an accountable owner of the goal; the hybrid literature shows that plan-driven and agile practice are routinely combined. Hierarchical planning explains why interactions between parts are where the difficulty lies. The agent literature shows that agents can be organised into roles and can resolve real issues in real repositories, and the human-centred literature frames the human's position as a choice on two dimensions. The same literature also supplies the objections set out at the end of Section 2.9.

What is missing is the combination of these parts in the setting that language-model fleets have recently made possible: one person directing many agents across many long-lived products. Five specific gaps follow.

First, the multi-agent development frameworks decompose a single run of a single program by phase or role. None, among those reviewed, keeps a persistent product-oriented hierarchy across many work units that independent agent sessions draw work from over time, nor states what keeps such a hierarchy coherent. The surveys of the field were read only at the level of their abstracts, so this statement is limited to the frameworks read and to what those abstracts report.

Second, the hierarchies of agile practice are defined largely by size, and the abstraction properties that Dijkstra and Parnas state for code have not, in the sources reviewed, been stated as checkable rules for planning artefacts. Parnas et al. (1985) come closest, for the modules of one program. Chapter 3 states such rules for a backlog.

Third, the hybrid literature establishes that teams combine plan-driven and agile practice, and reports which project disciplines tend to be run in which manner, but the sources read do not say where in a plan's hierarchy the agile part belongs or how it is kept from eroding the plan. Chapter 4 proposes a structural answer, the membrane, and Chapter 8 reports what one evaluation can say about it.

Fourth, the bottom-up discipline that Dijkstra used for verification has not been examined, in these sources, as a construction schedule for an agent fleet, together with an accounting of every existing file against the plan and a rule for when a container may close. Chapter 4 describes all three.

Fifth, the position of the human in such a system has been argued for (by Royce, by the Scrum Guide and by Shneiderman) and argued against (by Bainbridge, for automated control more generally) but not measured for this setting. No study among those reviewed sets out in advance criteria by which a "human as Visionary" arrangement could be judged to have worked or failed, and then applies them. Chapters 7 and 8 do so for one portfolio, for planning and then for building.

The literature on hierarchy and self-similarity in complex systems and organisations is reviewed in Chapter 6 (Section 6.6), where it is used, with the level at which each source was read recorded in Appendix A, Section A.8; most of those sources were read only at the level of a record, an abstract or a quotation.

This review is limited in ways that later chapters must respect. Several works that a fuller review would include were not read and are therefore not cited: the Project Management Institute's practice standard for work breakdown structures (cited in Chapter 6 by record only; no copy could be opened in either pass); Baldwin and Clark's book-length treatment of modularity; book-length treatments of user stories, including Cohn's; Brooks's essays on software project management, beyond the one cited in Chapter 11; the requirements-engineering literature on goal models; and the walking-skeleton practice associated with Cockburn, whose primary sources were not opened. Boehm and Turner (2003) was read only at the level of its abstract, and the surveys of language models and agents in software engineering (Fan et al., 2023; Hou et al., 2024; He et al., 2025; Liu et al., 2026), the agent systems other than ChatDev and the failure taxonomy, and the field studies of agent contributions were read only at the level of their abstracts. The literature on agents is large and changing quickly, and the selection here is not systematic. Each of these limits may qualify the gaps stated here. The claim of this section is accordingly limited to the sources listed in Appendix A: among them, the combination described above has not been stated or tested.

## Chapter 3 — Nested Hierarchy Abstraction, Planning Down

This chapter and the next define Nested Hierarchy Abstraction (NHA) as a method, independently of any one set of tools. This chapter covers the half that runs from the vision down: the roles, the artefacts, the hierarchy and the conditions that make it well formed, and the passes that reason about the plan before anything is built on it. Chapter 4 covers the half that runs from the leaves up, including the membrane, the method's agile joint. Chapter 5 states the principles that govern both halves, and Chapter 6 shows that the hierarchy has the same shape at every level. The instantiation in which the method was measured, with its particular ticket system, agents and repositories, is described only in Chapter 7, and the concepts below are deliberately stated in terms of roles and artefacts ("a ticket system", "the vision document", "an orchestrating agent") so that they can be carried to another setting.

### 3.1 The method in one page

NHA rests on one premise and one hypothesis. The premise is that a language-model agent keeps nothing between sessions except what is written down, and does what its brief says rather than what its author meant (Chapter 1); it is assumed further, and not tested here, that such agents can carry out most well-specified units of software work. The hypothesis is that, if the whole product is written down once as a hierarchy of maximally abstract descriptions flowing from one vision, most of the work can then be executed as a plan-driven cascade by agents, and the human can stay at the top, as the *Visionary*, rather than descend into the code.

The method has two directions. **Vision down**: the Visionary writes the vision once; each product's specification states the whole finished product; the specification is mirrored one to one in a tree of epics, features, stories and tasks; and the plan is reasoned about (its design, its gaps, its completeness) before it is built on. **Build up**: work units are taken in order of increasing complexity; within each, every piece of existing code is accounted for against the tree; the leaves are built in dependency waves; and the joints between finished sibling parts, the *membranes*, are built and proven last, tier by tier, so that each container closes on evidence that its parts work as one.

The method's central claim is about the relation between those two directions. The descending plan is a waterfall in the strict sense: the whole product is on paper before it is built, and most of the building follows the paper. But a plan written in advance cannot be expected to name every joint between its parts. NHA therefore pivots to iterative, discovery-driven work at two places only, and is designed to do so without abandoning the cascade. The first is the joint: a joint discovered during building becomes a membrane ticket that requires the parts it joins, so it is scheduled after them by the same dependency rule that orders everything else. The second is change: a change the Visionary introduces mid-build stops the affected work, is placed against the vision (and returned to the Visionary as one precise question if it conflicts), is decomposed into the plan's own units with the gaps it reveals filed as tickets, and the build resumes from where it left off. The bulk of each epic is plan-driven; the gaps that neither the plan nor the coding flow had surfaced, and the changes the Visionary adds, are handled as they arrive. Sections 4.5 and 4.6 develop this claim, and Chapters 8 and 9 test what can be tested of it.

### 3.2 Roles

NHA distinguishes four roles. They are roles, not people or programs: one person or one agent session may hold more than one, and the evaluation in Chapter 7 records which actor held which role in the case.

**The Visionary.** The Visionary is the architect in charge of the finished product, epic or feature, and the one human the method keeps in the loop. The Visionary owns the vision document, the single source from which every plan descends, and is its only editor. The Visionary signs off what the method routes to a person: milestones and their acceptance; decisions the plan cannot settle from the source, such as whether to fold a single-feature epic into its feature or to plan it further, or when to move a shared dependency to a new version; purchases, accounts and keys; and the runs that only a person can make, such as playing a game or making a paid call. The Visionary does not choose files, commands or implementations. The autonomy measures of the evaluation count the Visionary's hands: a unit of work is autonomous if it finished without them, other than for the steps reserved to the role. The subtitle of this dissertation, *Vision Down, Build Up*, names the two directions of the method from the Visionary's position: the vision descends from the Visionary, and the product is built back up to meet it.

**The orchestrating agent.** One agent session holds the plan for the Visionary between sessions. It turns the Visionary's words into specifications and briefs, files and links tickets, sets the order of work units, dispatches scoped building agents, records results, and decides questions that the vision settles, recording each decision where the Visionary can read and reverse it. It is the first translator of the vision. Because nothing in the method's own instruments checks that translation, the orchestrating agent is also the method's least-examined component (Section 9.4).

**Scoped building agents.** A building agent is given an explicit scope: one work unit (a repository, say) or an explicit list of tickets. It works only inside that scope, never the general queue by priority. It claims a leaf, builds it, verifies it by the evidence the leaf calls for, records the result, and leaves a *handoff* note: what it built, the interfaces it exposes, where the work lives, and what the tier above will need.

**The assembly agent.** When every part of a container has closed, an assembly agent, scoped to the container's work unit, builds the container's membrane. It starts from the container's design and its parts' handoff notes, not from a summary passed by message. It proves the joined flow by a recorded run and closes the membrane, which closes the container.

A fifth function, measurement, is deliberately kept outside these roles in the evaluation: the measures of Chapter 8 were taken by a read-only analyst agent working from the ticket store and the version history, not from the orchestrating agent's record. That separation is part of the evaluation design (Chapter 7), not of the method.

### 3.3 Artefacts

NHA keeps the state of the work in seven kinds of artefact. Each is a written record that survives any session; none depends on an agent's memory.

**The vision document.** One short document for the whole portfolio states what it is for, which products serve that purpose, and, for every shared concern, the one product that owns it (credentials, model calls, logging, deployment, the plan itself). The Visionary edits it; agents edit everything below it. It is the *single source*: every other artefact traces to it, and a conflict between two products is settled by reading it.

**The complete specification.** Each product carries one specification that states the whole finished product: which part of the vision the product serves, its epics, features and stories with their acceptance, its interfaces with the products it uses, and its milestones in release order, the last being the finished product. It is complete in the sense that nothing the product will become is missing from it. It is not frozen; it changes by recorded addition, and every change is logged.

**The work hierarchy.** The specification is mirrored one to one in a tree of tickets held by a ticket system (Section 3.4). The tree, not the specification, is what agents work from; the specification is the tree in prose. Because a document written at a moment drifts behind a tree that keeps growing, the method prefers that the specification's list of items be rendered from the tree rather than written beside it (Section 8.1.2 reports the drift that motivated the rule).

**The dependency graph.** Independently of the tree, a ticket may *require* another. The requires relation crosses products and levels. Layered, it yields the build waves (Section 4.1).

**The code ledger.** For each work unit, a ledger lists every tracked source file and the ticket in the unit's tree that accounts for it (Section 4.3). A file no ticket accounts for is unaccounted code.

**Membranes and handoffs.** A membrane is a ticket, one per container of two or more parts, whose work is the joint between those parts (Section 4.4). A handoff is a note written on a leaf when it closes, carrying the context the tier above needs (Section 4.7).

**The results record and the refinement log.** Each completed work unit adds one row to a results record (ledger before and after, debt filed and closed, membranes filed and closed, leaves closed, steps left for the Visionary), and every change to the method that the unit forced is entered, numbered, in a refinement log. The next unit uses the refined method.

### 3.4 The hierarchy

The hierarchy is the Vision Pyramid of Figure 1.1 written down: a whole covered by parts that are themselves wholes covered by parts, from the vision to the task. This section defines it formally; Chapter 6 examines why the same rules hold at every level.

#### 3.4.1 Levels, parents and requirements

Let $T$ be the set of tickets at a given moment. Every ticket carries one level $\lambda(t)$ from the ordered set

$$
L = \{\textit{vision} \succ \textit{product} \succ \textit{milestone} \succ \textit{epic} \succ \textit{feature} \succ \textit{story} \succ \textit{task}\}.
$$

The top three levels need not be tickets: the vision is a document, a product is a work unit with its specification, and a milestone is a record that epics join. They belong in $L$ because the chain from vision to task is meant to be unbroken. Every ticket below the top of its tree has one parent $\pi(t)$ with $\lambda(\pi(t)) \succ \lambda(t)$; a level may be skipped where nothing would sit in it, so the inequality is strict but not necessarily adjacent. The parent relation makes $T$ a forest, and the vision makes it one tree. Every ticket is open, closed, or closed as *won't do*, the last being a recorded decision that the work will not be built. Separately, $t \rightarrow u$ means that $t$ cannot be worked until $u$ is closed. A partial function $\omega$ assigns each shared concern to the product that owns it.

#### 3.4.2 Each level answers a different question

The levels are not sizes. Each answers a different question about the same body of work, in its own vocabulary:

| Level | Question it answers | Its vocabulary |
|---|---|---|
| Vision | What is the portfolio for? | Purposes, concerns, products |
| Product | What finished thing serves that purpose? | Users and the problem solved |
| Milestone | Where is a sensible place to stop and ship? | Releases and their acceptance checks |
| Epic | What outcome does the product deliver? | Outcomes a user would recognise |
| Feature | What capability makes that outcome true? | Capabilities |
| Story | What behaviour does someone see? | Roles, actions, observable results |
| Task | What code changes, in one session? | Files, classes, functions, commands |

The governing rule is that a level never names what lives below it. With $V_\ell$ the vocabulary proper to level $\ell$ and $V_{\prec \ell}$ the union of the vocabularies below it, the **vocabulary condition** is

$$
\forall t \in T: \quad \mathrm{words}(\mathrm{name}(t)) \cap \big(V_{\prec \lambda(t)} \setminus V_{\lambda(t)}\big) = \varnothing.
$$

An epic in which a file name appears has failed to make the file disappear, and so is a task with an epic's label. The condition carries over to plans the property Dijkstra (1968) described for the levels of a system, at each of which something below has "disappeared from the picture" (Section 2.3.2). It applies to names, not descriptions: a description may point downward as a note to whoever works the ticket, but the name is what the rest of the hierarchy reads.

#### 3.4.3 Structural conditions

Four further conditions relate an item to its children or to other trees.

**Covers.** For every ticket $p$ with children $C(p)$, finishing every child makes the parent true: $\big(\bigwedge_{t \in C(p)} \mathrm{done}(t)\big) \Rightarrow \mathrm{done}(p)$. This is the condition that allows a parent to close automatically when its last child closes. It corresponds to the rule for task reduction in hierarchical task network planning that any plan achieving a reduction of a task network also achieves the network itself (Erol et al., 1994), and to the requirement that a work breakdown structure define all the work to be performed (NASA, 2021, p. 17).

**Disjoint siblings.** Siblings do not overlap. If two features both need a piece of work, it belongs to one of them and the other requires it. Two agents given overlapping siblings will each build the shared part; we hypothesise that overlap is a principal source of duplicated work when agents build in parallel, which the present data do not measure directly. Together, covers and disjoint require a parent's children to partition its work.

**No buckets.** No epic or feature is named for an activity rather than an outcome or capability ("cleanup", "loose ends", "misc", "hygiene"). A bucket has no vocabulary of its own; its covering is vacuous and its disjointness unenforceable, so it is where work goes to escape the hierarchy. The one exception is a milestone's closing polish-and-release feature, whose stories are themselves named for outcomes.

**One owner per concern.** For every concern $c$ in the domain of $\omega$, work that implements $c$ lives in the tree of $\omega(c)$, and a ticket elsewhere that needs $c$ requires a ticket in the owner's tree:

$$
\mathrm{implements}(t, c) \Rightarrow \mathrm{product}(t) = \omega(c), \qquad \mathrm{needs}(t, c) \land \mathrm{product}(t) \neq \omega(c) \Rightarrow \exists u \in T_{\omega(c)} : t \rightarrow u.
$$

This applies across products Parnas's criterion of decomposition, under which each module "is characterized by its knowledge of a design decision which it hides from all others" (Parnas, 1972, p. 1056): each owning product hides one family of decisions (where credentials live, how models are called) from every product that uses it. It is the only condition that crosses trees, and in the case it is the one the build-up enforced most often, because duplicated concerns were what the comb most often found (Section 5.7).

Finally, the requires relation must be acyclic, so that it can be layered into waves (Section 4.1). Parnas (1972, pp. 1057–1058) defined hierarchical structure by a "uses" relation that is a partial ordering and called hierarchical structure and "clean" decomposition "two desirable but independent properties"; NHA keeps them apart in the same way, asking the tree to be clean and the requires relation to be a partial order, and checking both.

#### 3.4.4 Maximal abstraction

An item is **maximally abstract** at its level when it satisfies the vocabulary condition and when raising its name one step further would lose the ability to say whether it is done. "The credential store owns every credential" is maximally abstract for an epic: it names no capability, file or step, and it can still be checked by finding a credential the store does not own. "The credential store is good" is more abstract and useless, because nothing would ever show it to be done. "The credential store has a dashboard" is checkable but is a capability promoted to an epic. Maximal abstraction is therefore a two-sided bound: the vocabulary condition stops a name from being too concrete, and decidability stops it from being too vague. A set of siblings is maximally abstract when each is maximally abstract and together they partition their parent.

Only part of this can be checked by a program. A lint can find code vocabulary, bucket words and leading activity verbs, and it can list epics with a single feature for a person or agent to re-examine. Covering and decidability depend on meaning and remain matters of judgement. The evaluation reports how coarse the mechanical check is (Section 8.1.3).

#### 3.4.5 The leaf

Refinement stops at the task, sized so that one agent session can complete it and land it as one commit. Wirth's (1971) account of stepwise refinement ends decomposition at the facilities of the executing machine or language; in NHA the executing machine is an agent session with a bounded context, and the task is the unit it can hold. Leaves are the only items that are worked. A story with no tasks receives a planning pass that splits it when the queue reaches it. Because the leaf is defined by what one agent can hold, it is the floor at which the hierarchy's repetition of one shape stops (Section 6.3).

### 3.5 The specification and the tree

The specification and the tree are two views of one plan. The specification is written for reading: it holds the product's purpose, its acceptance lines in prose, its interfaces, its milestones and a dated change log of decisions. The tree is written for execution: it holds the same items as tickets, with their parents, requirements, status and history. The method requires them to mirror each other: every open ticket appears in the specification by identifier, and every identifier in the specification resolves to a ticket. Where the two disagree, the tree is authoritative for status and the specification for intent.

Two practical rules follow from the case's experience with this mirror. First, a document written once drifts behind a tree that other sessions and automations keep extending, so the mirrored list of items is rendered from the tree rather than maintained by hand, while acceptance lines and the change log stay hand-written. Second, a ticket is *seated* when it is filed: it receives a parent at the moment of filing, so that no work enters the system outside the hierarchy. Both rules were adopted after the first evaluation showed what happened without them (Section 8.1.2).

### 3.6 Reasoning about the plan before building on it

NHA assumes that a plan which is merely written down can still be wrong in ways that cost more to discover during building than before it; the assumption is not tested in this dissertation. The method therefore subjects the plan to three passes before a work unit is built.

**The design pass.** For each open container, a model reads the container's children, the requires links already present in its whole subtree, the relevant section of the specification, the specification's interface section, and the vision document's owner table, and writes a short design: how the children fit, in what order, through which interfaces, and which owners they depend on. The design is a proposal. It is reviewed by reading, and taken only with a reason; where it disagrees with the tree's existing links or with the specification's owner line, the tree and the specification win (Section 5.1).

**The gap pass.** For each open container, a second pass proposes what the tree lacks: requires links between siblings that the design implies, the membrane the container will need, and acceptance clauses of the parent that no child covers. Proposals are filed as proposed tickets or links and approved or rejected with a reason. A proposed link that expresses a preference rather than a dependency is rejected, since a false requirement delays work that could proceed (Section 5.7).

**The plan check.** A deterministic check lists what the plan still lacks and fails until nothing is found: open stories without acceptance or without a stated reason ("why"), open epics and features with no parts, epics with a single part, containers of two or more parts with no membrane, and a code ledger below complete. The plan check is the gate between planning and building. It does not judge quality; it ensures that nothing the method requires is absent.

These passes are where the plan "reasons about itself". They do not replace the Visionary's reading of the upper levels, and they do not decide anything the vision does not settle. What they add is that a container's design and its missing links are on paper, reviewed, before any leaf under it is built, which is the precondition for the assembly agent's work later.

### 3.7 What the Visionary decides, and what is decided for the Visionary

NHA draws one boundary sharply: decisions that the vision settles are taken by agents and recorded; decisions it does not settle go to the Visionary, explicitly, and the work they block waits on a named decision rather than on missing work. When an agent cannot settle a question from the source, it takes the reading that best fits the vision, records the call in the specification's change log for the Visionary to read and reverse, and keeps going. When work no longer fits the vision, it is closed as won't do rather than kept in the plan, a default the Visionary in the case stated directly: "it's better to mark a ticket as won't do than to keep it in and implement a feature that isn't wanted anymore" (Section 7.2).

Steps that only the Visionary can take (a purchase, a key, a sign-off, a run on hardware or in a game only the Visionary holds) are listed as Visionary steps on the work unit's results row and left open. They are never forced, and they are never performed blind by an agent on the Visionary's behalf. A leaf blocked by another product's pending decision is recorded separately from Visionary steps, because it unblocks without the Visionary when that product lands. Section 5.8 states this as a principle and gives the evidence for it.

Routing a decision to the Visionary does not guarantee that the decision, once made, holds the work to the vision. In an experiment on supervising an agent in everyday tasks, participants often approved actions outside the assigned task when asked, and the author notes that "a standing rule provides an advance boundary only when it settles a decision before the action occurs" (Yan, 2026, p. 10; Section 2.7). Rules that did settle the matter had a cost of their own: "never" rules blocked all 31 of the overreaching actions they covered, but also 11 actions the task required (Yan, 2026, pp. 9, 13). We hypothesise that the same holds here: that the Visionary's control rests more on what the vision settles in advance than on the number of sign-offs requested, and that a vision which settles too much will block wanted work. The case did not measure either.

### 3.8 Summary

Planning down in NHA produces, for each product, a complete written specification traced to one vision, mirrored in a tree whose levels answer different questions in different vocabularies, whose children partition their parents, whose shared concerns each have one owner, and whose requirements form a partial order. The plan is reasoned about by a design pass, a gap pass and a deterministic plan check before it is built on. The Visionary holds the vision and the decisions it does not settle; the orchestrating agent translates the vision into the plan; scoped building agents and assembly agents carry it out. Chapter 4 describes how.

## Chapter 4 — Building Up, and the Joints Between Parts

Chapter 3 described how NHA writes a product down from the vision. This chapter describes how the product is built back up from its leaves: the order in which work units are taken, the waves within them, the comb that accounts for every file, the membranes that join finished parts, the pyramid order in which tiers close, the scoped agents and handoffs that carry context between tiers, and the evidence each kind of work must leave. Section 4.5 states the method's central claim, that this arrangement is a plan-driven cascade with agile, iterative work confined to the joints, and sets out why the method is designed so that the pivot at a joint does not interrupt the cascade.

### 4.1 Waves and roll-up

The tree and the requires relation are two structures over one set of tickets. The tree says what must be done and what it adds up to; the requires relation says what must wait for what. Building is driven by the second and recorded in the first.

**Requirements on containers.** A requirement on a container stands for requirements on all of its open leaves, because a container is done only when they are. A requirement from an item to its own ancestor, or from an ancestor to one of its own descendants, orders siblings within one subtree; it is not a dependency of the whole subtree on itself. Both readings matter in practice: the first instrument built for this method treated an ancestor's link to its own descendant as a dependency of every leaf beneath the ancestor, and so reported 173 cycles that did not exist (Section 8.1.3). The converse hazard is a cycle that exists only when the two levels are combined: a feature that requires another feature as a whole, while a story inside the second requires a story inside the first. Each link is acyclic at its own level; together they loop. An instrument for the method must expand container requirements to leaves before it checks for cycles.

**Waves.** Let $R(t)$ be the set of open leaves that leaf $t$ must wait for, after container requirements are expanded. The wave of a leaf is

$$
w(t) = \begin{cases} 0 & \text{if } R(t) = \varnothing,\\ 1 + \max_{u \in R(t)} w(u) & \text{otherwise.}\end{cases}
$$

This is a layering of the directed acyclic graph by longest path from its sources, a refinement of topological sorting (Kahn, 1962). Every leaf in one wave can be worked in parallel, in any work unit, by any agent, because none waits on another in the same wave. The sequence of waves is the *waterfall*: every open leaf in the portfolio, in an order in which it can be built.

**Roll-up.** Only leaves are worked. When the last child of a container closes, the container closes, and so on up the tree. Covering (Section 3.4.3) is what makes the roll-up sound: if a parent's children were chosen so that finishing them makes the parent true, closing the parent when they close requires no further judgement. NHA adds one condition to roll-up, the pyramid order of Section 4.4.3: a container of two or more parts does not roll up unless one of its parts is its membrane.

### 4.2 The order of work units

A portfolio is built one work unit at a time (in software, typically one repository), in order of increasing complexity. Complexity is measured mechanically, for example as thousands of lines of tracked source (the code the comb must account for) plus the number of open leaves (the work still to build), so that the order is fixed before building starts and cannot be fitted to results. The first unit is the pilot, which tests the method itself. The largest products are pinned to the end of the order, on the hypothesis that they gain most from a method refined on the units before them; the evaluation did not reach them (Section 1.7).

The simplest-first order is a default, not a law, and one rule overrides it. **Pull forward**: when a leaf in one unit requires a leaf in another, the required leaf is built first, wherever its unit sits in the order. The same applies to any work the method itself requires (its tools and its views of the plan): that work is built first, in the product that owns it. Pulling forward lets the shared platform be built as products need it rather than all at once, and it makes explicit the one way a simple unit can depend on a complex one. Every pull forward is recorded, because each is a small counter-example to the order (Section 8.2.1 reports how often the order bent).

Each unit then passes through the same steps: *reason* (the design and gap passes of Section 3.6), *comb*, *membranes*, *build*, and *record*. Where the machine that hosts the agents cannot spare the resources to build, the steps split into a plan phase (reason, comb, membranes and plan check, which need only reads and ticket operations) and a build phase (debt, leaves and membranes, which need compilers, engines and browsers), so that the order keeps moving and the code stays accounted for while building waits (Section 5.6).

### 4.3 The comb: every file accounted for

#### 4.3.1 The ledger

The comb is the step that makes the plan and the code agree. For a work unit with tracked source files $F$, a ledger assigns to each file the ticket in the unit's tree that accounts for it, $\ell : F \rightharpoonup T$. A file is *accounted* when $\ell(f)$ is defined and $\ell(f)$ is a seated ticket of the unit's own tree that is not closed as won't do. The comb is complete when

$$
\frac{|\{f \in F : f \text{ accounted}\}|}{|F|} = 1.
$$

A ledger may be seeded from history, by crediting each file to the ticket named in the commits that touched it. NHA treats such a credit as a claim, not an account (Section 5.1): the comb reads every file and either confirms the credit or replaces it with an assignment whose reason is stated.

What counts as a source file is itself a decision. A pattern that misses a product's real code (build-kit files, static pages, a game modification's install layout, a plug-in's own source inside a folder the pattern treats as vendored) produces a ledger that reads complete while the product is invisible to it. The comb therefore states the tool's count beside the count obtained by reading whenever they differ.

#### 4.3.2 What the comb does with each file

Each file that is not yet accounted falls into one of five cases:

| The file is... | The comb... |
|---|---|
| Part of a behaviour a seated story already covers | assigns it to that story |
| A behaviour the product should keep, but no story covers it | files the missing story as already built, adds it to the specification, and assigns the file to it |
| Disordered: it mixes concerns, duplicates something, re-implements a shared concern, or does not fit one story | files a *debt* story, "abstract and rebuild" the behaviour, under the feature it belongs to, and assigns the file to it |
| Not wanted: dead, superseded or outside the specification | files a removal task, labelled debt, and assigns the file to it |
| Generated, vendored or data | assigns it to the unit's tooling story with a note, or adds the pattern to the vendor rule |

No file is too small for the comb. The rule that settles most borderline cases is **one reason to change**: a file may be assigned to the lowest ticket covering everything it serves only if everything it serves sits under that ticket and the file has one reason to change. A file serving stories in two features, or mixing two concerns, is debt however small, unless it is the composition root that joins those features, in which case it is recorded as their container's built membrane (Section 4.4.4). After a debt story moves code, the rows it assigned return to the feature that owns the behaviour, and the debt keeps only the files it created.

The comb is the step where NHA meets technical debt. Cunningham (1992), who introduced the metaphor, wrote that "shipping first time code is like going into debt", that a little debt speeds development "so long as it is paid back promptly with a rewrite", and that whole organisations can be brought to a standstill "under the debt load of an unconsolidated implementation". The term has since come to cover a wide range of phenomena (Kruchten et al., 2012, abstract). The comb is designed to make the debt enumerable: every unaccounted or disordered file becomes a ticket with an owner and a place in the waves, rather than a judgement about the codebase as a whole.

### 4.4 Membranes: the connective tissue

#### 4.4.1 Definition

A **membrane** is the one story, per container of two or more parts, whose work is to make the parts work as one. It wires the siblings together (state they share, events they pass, data one hands the next, the single flow a user takes through them) and proves the container's own acceptance end to end. Structurally, a membrane is a story labelled as such, part of its container, and it requires every sibling:

$$
m \in C(p), \quad \forall s \in C(p) \setminus \{m\} : m \rightarrow s.
$$

So the membrane is the last leaf of its container, by the same wave rule that orders every other leaf, and the container closes when the membrane does. A container with a single part needs no membrane: its part is its acceptance. The agent that builds a membrane first rewrites the membrane's summary to say which parts meet and how.

#### 4.4.2 Why membranes are needed

Covering (Section 3.4.3) says that finishing the children makes the parent true. It is a property of how the children were chosen, and it is assumed, not checked, when a parent rolls up. But the children of a container are chosen before any of them is built, and the plan cannot be expected to name every interaction its parts will turn out to have. Two sibling stories may both need to edit one registration point; a leaf may widen an input that its sibling consumes; two features may share state that neither owns. In each case each sibling can be done, correctly, and the container still not work. The membrane is the place where that residue is built and where covering is checked rather than assumed. Erol et al. (1994) located the corresponding difficulty in hierarchical task network planning, concluding that "handling interactions among non-primitive tasks is the most difficult part"; the membrane places that work at one point per container.

The requirements-traceability literature frames the underlying need. Gotel and Finkelstein (1994) define requirements traceability as the ability to follow the life of a requirement forwards and backwards, "through all periods of on-going refinement and iteration". A container's acceptance is such a requirement, and a roll-up that closes it on its children alone leaves no trace from the acceptance to evidence that it holds. The membrane's design note and recorded run are intended to be that trace, written where the parts meet.

#### 4.4.3 The pyramid order

Membranes stack. A feature's membrane joins its stories. An epic's membrane joins its features, and so requires their membranes. A milestone's acceptance checks join its epics. Each tier is built only on the tier below it, so that the finished product is a pyramid in which every level has been proven to work as one before the level above it is built on it.

The pyramid order is a constraint on closing: no container of two or more parts closes before its membrane, and no membrane closes before any of its siblings. The requires links make the second half automatic. The first half needs a guard in the tool that performs roll-ups, because a container whose last ordinary part closes before its membrane has been filed would otherwise roll up on that part alone. The guard refuses the roll-up and reports the missing membrane. The evaluation measures this constraint directly (criterion B4, Section 7.4), and the sample missed it: two containers closed before their membranes at the primary measurement and four at the re-measure (Section 8.2).

#### 4.4.4 Built membranes

Not every joint is new work. A product that already exists has composition roots (an entry point, a registration file, a shared configuration) that join its features. The comb records such a file as its container's *built membrane*: a membrane story filed as already closed, naming the file and the parts it joins. Where a composition root joins several epics and no ticket sits above an epic, it is recorded under the core epic, naming every epic it joins. Debt found under a closed container is filed under it without reopening it, because reopening would cascade new membranes onto built work.

#### 4.4.5 Recognising joints during the flow

Membranes are filed in two ways. Before building, a tool lists every open container of two or more parts that has no membrane and files a skeleton membrane for each, for approval. During building, joints that the plan did not name are recognised as they surface: when a leaf turns out to need another leaf's output, or two siblings turn out to share state, or a run of one leaf exposes a defect in a sibling. Each is handled the same way: a requires link between the leaves that are actually ordered, and the joining work placed in the container's membrane (or in a new leaf), never inside one of the siblings. An edit that two sibling leaves must both make to one shared file belongs to their membrane for the same reason.

The membrane's evidence is the build plus one recorded run of the joined flow that is not a test suite: the application launched, the command-line tool run on real input, the published artefact checked, the documents cross-read so that every link resolves and every code reference names real source. The run is written in the membrane's close note. Where only the Visionary can make the run (it needs a game, paid access or hardware the Visionary holds), the membrane stays open as a Visionary step with the exact run written down. A membrane closed with no change and no recorded run is empty ceremony, and the evaluation counts it as such.

#### 4.4.6 Contracts: a joint fixed before its sides

A membrane is built last. Some joints cannot wait that long, because the leaves on either side are to be built at the same time, by different agents or in different products, and each needs to know what the other will do. For these the plan files the joint twice. The first filing is a **contract**: a leaf of its own that fixes only what crosses the joint (a record and its fields, a file's path and format, an interface, the rules for changing them) and that every leaf on either side requires. The second is the membrane, which requires the leaves on both sides and proves that they meet:

$$
\forall s \in \mathit{sides}(k) : s \rightarrow k, \qquad \forall s \in \mathit{sides}(k) : m \rightarrow s.
$$

The two requires relations point in opposite directions, so a contract falls in an early wave and its membrane in a late one, with the sides free to be built in parallel between them. A contract does not replace a membrane. It says what the parts have agreed, and only a joined run shows that they keep the agreement.

One epic of the case, planned after the primary measurement to let one product run across several machines, was filed this way, with four contracts under one story (Appendix C, Table C.4; S7):

- **Node identity**: the one record by which a machine is known, meant to be shared by the existing product and a new network product.
- **Repository pushed**: the event announcing a push, and the marker file it leaves in each checkout. The product that receives the event writes the marker; a hook owned by a second product reads it before an agent's next turn.
- **Agent launch**: everything needed to start an agent session, with the precondition that its checkout exists and is current.
- **Network seam**: the interface behind which the present third-party network and its planned replacement would both sit.

All four contracts closed before any leaf that required them. How they fared depended on whether both sides were built. The repository-pushed contract is the clearest case: its four consumers, in two products, all closed the same day against one written path and one line format. The launch contract's two consumers closed too. The network seam gained its first implementation at once, by moving the existing network behind it, and a day later separate work added an implementation of a kind the contract had not listed, by extending the interface's list of kinds. The planned replacement it was written for was never built. The node-identity contract has no built consumer: all three leaves that required it were closed as not to be done, and its record is used by nothing else in the product's source.

The membranes over these joints did not fare as well. Only one, over part of the launch joint, closed, and it closed on command-line checks with its on-screen steps left to the Visionary. The one that was to show a push from one machine reaching an agent on another was never run, because it waited on a step reserved to the Visionary and the epic was dropped first (Section 8.2.8). The case therefore shows that a contract lets two products be built against one agreement. It does not show, by the method's own test, that the joined flow works.

### 4.5 The central claim: a waterfall body with two agile pivots

The method's central claim can now be stated precisely. In NHA, an epic is executed mostly as a plan-driven cascade, and it pivots to iterative, discovery-driven work at only two places: at the joints between its parts that neither the plan nor the coding flow had surfaced (the membrane), and at a change the Visionary introduces while the build is under way (change intake, Section 4.6). The method is designed so that the cascade is not abandoned to make either pivot: a membrane is scheduled by the dependency rule like any other leaf, and a change is decomposed into the plan's own units before work resumes where it left off.

**The waterfall body.** Everything above the leaves is fixed in advance: the vision, the complete specification, the tree, and the requirements between leaves. The leaves are built in waves by agents that do not need to discuss their work with each other, because each works from a written ticket in a known order. This is the plan-driven half, and it is a waterfall in the sense Royce (1970) described: a whole system documented before it is built, with iteration expected between adjacent steps but not across remote ones (Section 2.2.1).

**The agile joints.** The membrane is where the method admits that the plan is incomplete. A joint discovered during building is not treated as a failure of the plan to be corrected by replanning; it is an expected residue, recorded as a membrane, built iteratively (design from the parts' handoffs, build, run the joined flow, fix what the run shows, run again), and closed only on evidence. Within a membrane, work proceeds in short cycles judged by working software, following the agile principle that "working software is the primary measure of progress" (Beck et al., 2001, principle 7); outside it, work proceeds by plan.

**Why the pivot is designed not to interrupt the cascade.** Three properties of the method are meant to keep the joint from stalling the flow. First, a membrane requires every sibling, so it is scheduled after them by the same rule that orders every other leaf: recognising a joint adds a ticket at the end of its container's subtree, not a stop in the middle of it. Second, the joint's work belongs to the membrane, not to any sibling, so a building agent that discovers a joint does not widen its own leaf; it records the joint and finishes the leaf it was given. Third, a membrane is scoped to its container, so iteration at one joint does not reopen siblings elsewhere: a defect a membrane run finds in a closed leaf is fixed under the membrane as joining work, and a defect found before the membrane exists is filed as its own fix leaf (Section 5.2). These are properties of the design; whether they hold in practice is a question for the evaluation.

**What the claim does not say.** The claim is not that the plan is right, nor that joints are rare. It is the hypothesis that joints are local: that the interactions a plan misses are, for the most part, between siblings of one container, and can be repaired where those siblings meet without revising the plan above them. If that is false, membranes will keep reaching upward, reopening containers and revising specifications, and the cascade will in effect be replanned at every tier. Chapter 8 reports what the evaluation can say about this, and Chapter 9 weighs it against the literature on hybrid processes, which reports that most surveyed companies use hybrid methods (Klünder et al., 2019, abstract) and that most such combinations take a traditional process as the framework with agile practices inside it (Kuhrmann et al., 2017, abstract).

### 4.6 Change intake: stop, decompose, resume

Membranes cover the gaps that building surfaces. The second pivot covers the changes the Visionary introduces. The method's goal, in the words of the Visionary of the case, is "a 100% working system of building that allows a Visionary to direct and the LLM to code and no room for miscommunication because it was all built with the end goal in mind and if something needs to be added, it stops breaks things down into the correct lego pieces again and resumes where it left off, adding any tickets that need to be created to respond to gaps in the initial logic." Change intake is the mechanism that statement describes. It has four steps.

**Place the change against the source.** A change that arrives during building is first read against the vision document and the affected product's specification. The question is not yet how to build it but whether it fits the vision as written, and where in the hierarchy it belongs: a new outcome (an epic), a new capability under an existing outcome (a feature), a new behaviour (a story), or a correction to something already planned.

**A change that conflicts goes back as one question.** If the change conflicts with the vision, or the vision does not settle where it belongs, it is returned to the Visionary as one precise question, stating the conflict and the alternatives, and it is never resolved by an agent's guess. This is the step meant to leave no room for miscommunication. We hypothesise that an agent's interpretation is the main path by which an instruction is misread into the plan, and that replacing interpretation with a question wherever the source does not decide closes that path; the case provides no measurement of either.

**A change that fits is decomposed into the plan's own units.** The change is broken down by the same rubric as the original plan (Chapter 3): epics, features, stories and tasks, each as abstract as it can be, seated in the tree and mirrored in the specification. The decomposition also looks sideways: where the change reveals a gap in the initial logic (a joint the original plan did not name, a prerequisite it did not record), the gap is filed as a ticket, a membrane or a requires link, exactly as a gap found by building would be.

**The order is restamped and work resumes.** The new leaves and links change the dependency graph, so the waves are recomputed. Leaves in flight finish under their own scopes; leaves that the change makes wait are held by their new requires links rather than stopped by hand; and every agent resumes from the handoffs and the tree, which now include the change, rather than from a summary of it.

Change intake and the membrane are the method's two agile pivots. Both admit that the plan is incomplete, and both repair the incompleteness in the plan's own terms (tickets, links and membranes) rather than by replanning from the top or by letting a building agent widen its leaf. The difference is where the incompleteness comes from: the membrane handles what the build surfaces, and change intake handles what the Visionary adds. Of the two, the membrane is the one the evaluation measured. Change intake is specified here as the step that completes the system; in the case it is being built as a feature of the ticket system and has no results yet (Sections 7.2 and 11.2).

### 4.7 Scoped agents, handoffs and assembly

Building agents in NHA are bound to scopes, not to the queue. A building agent receives one work unit or an explicit list of tickets, and works only those. It never takes the next ticket by priority from the general queue, because the general queue mixes siblings that share files and containers whose parts are still being built, and in the case agents that took sibling stories by priority in one shared checkout collided on the files their stories shared (Section 5.4).

Within a scope, prerequisite-free leaves are built by separate agents in parallel, provided their files are disjoint and their requires links are set before dispatch. When a leaf closes, its agent writes a handoff note: what was built, its interfaces, where it lives, and what the tier above needs. When every part of a container has closed, an assembly agent scoped to the container's unit reads the container's design (from the design pass) and its parts' handoffs, builds the membrane, proves the joined flow and closes it. The handoff notes are the method's means of carrying context between tiers, in place of a summary passed by message; that such a summary loses detail at each transfer is an assumption of the method, not a measured result.

Binding agents to scopes is enforced, not requested. The ticket system keeps a scope table (which agent may take which tickets); the queue and any automatic allocation leave out tickets scoped to another agent; a claim from a session that no longer exists lapses; and a claim from an agent working in a different unit's window is refused. Agents in one session write scratch files only to their own folders.

### 4.8 Evidence proportionate to the claim

NHA asks every leaf to leave evidence, and it grades the evidence by what the leaf claims. A leaf that adds code that compiles and does not claim a behaviour is verified by its build. A static page, which has no build, is verified by a measured render: screenshots compared before and after, overflow measured. A refactor that claims "no change in behaviour" is verified by running the previous and the new version on the same input and comparing outputs, not by asserting it. A refactor of user-interface code is verified by a run that exercises the moved behaviour, or the gap is named as a step for the Visionary. Where no compiler exists for the language on the machine, a build check is a parse, an undefined-name pass and a lost-line comparison, with a negative control that proves the parser rejects broken input. A membrane is verified by a recorded joined run. And a run that only the Visionary can make (play the game, make the paid call) is left as a Visionary step with the exact run written down.

The test suite is deliberately not the default evidence: it is run when the Visionary asks for it. The reasons given are cost and independence. A test suite is written by the same agents whose work it checks, and runs in seconds whether or not it covers the joint; a recorded run of the joined flow is cheap to read, and the method assumes it is harder to satisfy without the behaviour being present. Section 5.3 states this as a principle, and Section 8.2.6 reports defects that runs found and builds and tests had not; the case offers no comparison of how many defects each kind of evidence missed.

### 4.9 Safeguards the tooling enforces

The method's working assumption is that a rule stated only in a brief does not bind an agent that did not read the brief, so that a method executed by agents depends on the rules its tools enforce. NHA's instantiation therefore moves its rules into the tools as they are found, and a lesson met while building one unit becomes a rule in the brief, then a story in the product that owns the tool, then a constraint enforced for every unit after it. The safeguards, stated generally, are:

- **Roll-up guard:** a container of two or more parts does not close unless one part is its membrane, and it does not close while its own requires links are open.
- **Scope table:** tickets are bound to agents; the queue does not offer them to others.
- **Claim hygiene:** a claim names its agent and session, lapses when the session ends, and is refused outside the agent's own unit.
- **Plan check:** a deterministic gate between planning and building (Section 3.6).
- **Read-back:** every filed ticket's labels, links and approval are read back before the commit that records them.
- **Commit by path:** an agent commits only the files of its own ticket, by path, with the ticket's identifier in the subject; it never stashes, resets or discards another agent's work in a shared checkout.
- **Tools never write into what they measure:** measurement and plan checks write to a scratch location or compute in memory; only the unit's own build-up step writes its ledger.
- **Verified install:** a change to a tool every agent runs is not done until the installed tool has been run and shown to have it; the installer verifies its own swap.

The last safeguard was added after the evaluation's primary measurement traced two of its misses to a guard that had been built but not installed (Sections 5.5 and 8.2.5).

### 4.10 Recording and refining

Each completed unit adds a results row and enters every refinement it forced, numbered, in the refinement log. A refinement is anything about the method that did not work in that unit, together with the change made to the method page or the tools. The next unit uses the refined method. This is how the pilot tests the method and how the method is meant to improve along the order. It is also a risk to the evaluation, because the method under test is not fixed while it is measured; Chapter 7 says how the pre-registration handles that, and Chapter 10 counts the cost.

### 4.11 Summary

Building up in NHA takes work units simplest first, pulling forward what another unit or the method itself requires. Within a unit, the comb accounts for every file against the tree and turns disorder into debt tickets; leaves are built in waves by agents bound to scopes; each container's joint is built and proven by an assembly agent as its membrane; and tiers close in pyramid order, guarded by the tool that performs roll-ups. Evidence is proportionate to the claim, and a membrane closes only on a recorded joined run. A change the Visionary introduces is placed against the vision, returned as one question if it conflicts, decomposed into the plan's units if it fits, and the build resumes from its handoffs. The result is designed as a cascade that follows the plan for most of its length and iterates only where finished parts meet and where the Visionary changes the plan; Chapter 8 reports that, at the primary measurement, the sample met the comb's bar and missed the bars for debt, membrane coverage and pyramid order. Chapter 5 states the principles that the method's refinements converged on.

## Chapter 5 — Principles

Chapters 3 and 4 defined NHA's roles, artefacts and procedure. Applying the method to its first work units forced 104 numbered refinements, recorded as they were made in the build-up's raw log (Supplementary Data S1, entries L1 to L50; each refinement is numbered R1 to R104 there). Most refinements are local: a file pattern, a flag, the wording of a brief. Read together, they converge on a small number of principles, each of which explains a family of refinements and the failure that family prevents. This chapter states those principles. Each section gives the principle in general terms, the failure it prevents, the mechanism by which the method enforces it, and one or two instances from the case as evidence. The case instances are evidence for the principles, not their definition. Two limits apply to that evidence. First, the principles were distilled after the fact from the same record that supplies the instances, so the record illustrates them but cannot test them; where the record also shows a principle absent or failing, the section reports it (Sections 5.4, 5.5 and 5.8). Second, every instance comes from one case: one portfolio built by one agent fleet under one Visionary. The principles are worded in general terms so that they could be applied with another ticket system and another agent fleet, but that they would hold there is a hypothesis the present data do not test. Appendix C maps every refinement to the principle that absorbs it.

### 5.1 Claims are not evidence

**Principle.** Any statement the system makes about itself (a history credit, a tool's count, a model's design, a closed story's description, a log entry) is a claim. The method acts on it only after reading what it describes: the code, the installed tool's output, the tree's existing links, the ticket store's own history.

**The failure it prevents.** A plan that agrees with itself on paper while disagreeing with the code. The most direct case is a ledger seeded from version history. History credits each file to the ticket named in the commits that touched it, so a file created by a commit that happened to name a packaging story is "accounted for" by that story whether or not the story describes it. A ledger built this way can read 100 per cent and be wrong row by row. The same failure appears wherever a mechanical reading stands in for a reading of content: a repository-wide sweep task that touched every file looks more specific than the story the file implements; a commit named by seven tickets credits every file it touched to one of them; a source pattern that does not recognise a product's language reports the product as having no code.

**Mechanism.** Only an assigned ledger row, written after the file was read and with its reason stated, counts toward the comb. History credits seed the comb and are then confirmed or replaced. The tool's count is stated beside the count by reading wherever they differ. A design proposed by a model is reviewed against the tree's existing links and the specification's owner line before it is taken, and the model that answered is named. A closed story's claim is read before new work builds on it, and a claim that does not hold becomes a fix following up the closed story. Every filed ticket's labels, links and approval are read back before they are committed. The before-rate of a ledger is captured before anything is filed, because filing built stories with commit references inflates it.

**Evidence.** In the second work unit, a build kit, the history ledger read four of four files accounted, all credited to one story about a properties import because the commit that created them named it; the comb read them and reassigned all four to the feature they serve (S1, L7). In a later unit, reading every file found three of five history credits wrong: an installer credited to an image-upload story, a scheduled-task script credited to a closed story rather than the open task that removes it, and a script implementing about eight stories credited to one settings story (S1, L19). Across the ten-unit sample, all 141 ledger rows at measurement are hand-assigned rows, and 43 of them are seated on tickets the comb itself filed for code that had no story (S3, B1). The principle also governs the evaluation: the independent measurement read the build-up log as claims and checked them against the ticket store and the version history, and in doing so it found two membrane-coverage misses and two early roll-ups that the log, written by the system measured, had not reported (S3; Section 8.2).

### 5.2 The joint is a first-class unit of work

**Principle.** The work of making sibling parts work as one belongs to a ticket of its own, the container's membrane, and to no sibling. Joints are recognised before building where the plan can see them and during building where it cannot, and each is built where the parts meet. Where both sides of a joint are to be built at once, what crosses it is fixed first, in a contract both sides require.

**The failure it prevents.** Two failures, which are mirror images. In the first, siblings each do part of the joining work: two leaves both edit one shared file, and whichever commits second either swallows the other's lines or loses its own. In the second, nobody does it: every leaf is done, the container rolls up on covering alone, and the parts have never run together.

**Mechanism.** One membrane per container of two or more parts, requiring every sibling (Section 4.4). An edit two siblings must both make to one shared file goes to the membrane. A composition root that already joins parts is recorded as a built membrane. A membrane's brief names the open leaves under its parts, so that it can be closed in the session that builds it; its acceptance names a run an agent can make, or is marked as the Visionary's from the start. A defect that a membrane run finds in a closed leaf is fixed under the membrane as joining work; a defect found before the membrane exists is filed as its own fix leaf. A defect one leaf's run finds in a sibling is reopened and fixed under the sibling's own identifier. The joined flow is run once on sample input before the first debt is built as well as at the membrane, so that a defect in a closed leaf surfaces early. A joint between leaves built in parallel, above all one between two products, is filed as a contract leaf that each side requires, and its membrane still proves it at the end (Section 4.4.6).

**Evidence.** The principle was found by collision before it was planned. Three agents working one repository's planning tool at once took two sibling stories that both had to register commands in one file; committing by path took the whole file, so one agent's commit absorbed the other's lines and the main branch briefly referenced commands with no code (S1, L5). The shared registration point was connective tissue between siblings that no story owned. Later, a membrane run found what each part's own verification had not: in one work unit, the joined run of an image pool showed that the review step's resume key named file slots rather than pictures, so a re-harvest reusing file names would have counted new pictures as already reviewed; the fix went in under the membrane (S1, L36). In another, a baseline run of the joined flow, made before any membrane was built, showed that a closed leaf threw on a model whose skinned mesh sits at the scene root (S1, L41).

Contracts were tried in one later epic, outside the evaluation's sample (Section 4.4.6; Appendix C, Table C.4; S7). Of its four contracts, the one that crossed two products let the writer of a marker file and its reader be built on the same day in separate repositories. Another was written for a product that was never built, and nothing uses it. A contract is thus also a guess about which sides will exist, and it earns its cost only when both do. The membranes over these joints were never run, except over part of the launch joint, so the evidence is for building in parallel, not for the joined behaviour.

### 5.3 Proof is a recorded run of the behaviour claimed

**Principle.** The evidence a unit of work leaves is proportionate to what it claims, and a claim about behaviour is proven by running the behaviour, recorded where the next reader will find it. A build proves that code compiles; it does not prove that a refactor changed nothing, that a page renders as before, or that two parts work together.

**The failure it prevents.** Behaviour changes passing as no-ops. Agents verify by building, and a build is silent about what the code does; a test suite written by the same agents is silent about the joints it does not cover. Without a run, a "no change in behaviour" refactor of shipped code moves its risk onto whoever runs it next.

**Mechanism.** The ladder of Section 4.8: a build for code that claims no behaviour; a measured render for a page; outputs of the previous and new versions compared on the same input for a refactor claiming no change; a run exercising the moved behaviour for user-interface code; a parse, an undefined-name pass and a lost-line comparison with a negative control where no compiler exists; a cross-read (every link resolves, every code reference names real source) for a membrane joining documents; a recorded joined run for any other membrane. A fake that reproduces a live service's refusal turns a defect seen only against a paid service into a local check. A candidate defect that depends on a configuration setting is judged by reading that setting in every consumer. A smoke run on fake input judges the path, not the skill, and separates harness failures from product failures before any product code is touched.

**Evidence.** For a static site with no build, debt that moved a copied brand block into one stylesheet was verified by ten headless screenshots, pixel-identical before and after (S1, L10). Where no compiler for a 2,797-line scripting-language modification existed on the machine, a parser accepted a name left behind by a move; the undefined-name pass caught it before commit, and the negative control showed the parser did reject broken input (S1, L45). In a logging tool, one leaf's recorded run found that a sibling's log policy was overridden by the logging library's own defaults, which the sibling's build had not shown; the sibling was reopened and fixed (S1, L43).

### 5.4 Scope binds agents, not priority

**Principle.** An agent works only what it was given: one work unit, or an explicit list of tickets. It does not take work from the general queue by priority. Context passes between tiers in written handoffs, not in messages.

**The failure it prevents.** Collisions and lost context. Agents that draw sibling stories from a shared queue by priority, in one shared working copy, collide on the files those stories share; an agent that takes over a unit someone else began is told by message what was done, and detail is lost at every such transfer.

**Mechanism.** The scope table, the queue's exclusion of tickets scoped to another agent, lapsing claims, claims refused outside the agent's unit, and private scratch folders (Section 4.7). Handoff notes on every closed leaf, and an assembly agent that starts from the container's design and its parts' handoffs. A building agent's prompt to its own sub-agents carries the standing rules, because a rule the orchestrating agent knows is invisible to a fresh sub-agent unless its prompt states it. A long publishing job that pushes rebases before its push, so that a leaf landing during the run does not fail it.

**Evidence.** The principle was stated by the Visionary of the case, after the collisions of Section 5.2, as the method's cornerstone: build what has no prerequisites in separate agent sessions and assemble it in closely related ones, because "this way you can always be sure that CLIs are concentrating on only the tickets they are concerned with and not randomly picking up stories because their priority is lowest" (S1, L14). Two instances show it working and one shows its absence. A scoped agent's window refused it an edit to a file outside its unit, which was the rule doing its job; the brief, not the agent, had been wrong (S1, L15). Inside one unit, leaves with disjoint files and their requires links set before dispatch ran as parallel sub-agents without a collision, including a membrane unblocked mid-session (S1, L19). And where units had been built before their scoped agents started, the orchestrating agent had to tell the new agents by message what was already done: the handover by message that the handoff rule exists to avoid (S1, L14).

### 5.5 A fix counts only once installed and observed

**Principle.** A change to a tool that every agent runs is not in force when its source is committed, nor when its ticket closes. It is in force when the installed tool has been run and shown to have it. The installer verifies its own swap.

**The failure it prevents.** Protection on paper. A guard built in source protects nobody while agents run an older installed copy; worse, the record says the guard exists, so a violation it should have prevented is read as impossible.

**Mechanism.** A tool story's done includes its install; installation is done only when no instance of the tool is running and is verified by running the installed tool against a case it should now handle; tools publish from a clean archive of the committed source; and the refinement log states the installed tool's behaviour, not the source's. Generated views that a close changes (a repository's list of its own tickets) are regenerated in the same commit as the close, so that the view does not drift.

**Evidence.** This principle carries the evaluation's main causal finding in the case. The roll-up guard of Section 4.4.3 was built and its ticket closed, and the build-up log recorded that the early roll-up it prevents "can no longer happen" (S1, L21). Hours later a container rolled up without a membrane, because the installed tool predated the guard (S1, L28). The primary measurement then showed that the installer had reported success while its swap failed under a locked file; that one defect explains the second early roll-up, the missing closer records behind the autonomy criterion's inference, and the apparent absence of two source-pattern refinements from the installed ledger tool, which on reinstall proved to have been in the source all along (S1, L48, L49; S3). The installer was fixed to verify its swap and the guard's install closed; the refinement that states the principle, R103, is the last of the build-up's refinements before the re-measure (S1, L49).

### 5.6 The machine is part of the build

**Principle.** The machine that hosts the agents, the plan's database and the build tools is a resource the plan must account for, like any other prerequisite. Free memory, disk contention, cold caches and the availability of the ticket store bound the method's throughput, and they are measured, not assumed.

**The failure it prevents.** Stalls misread as defects, and a plan halted by its own infrastructure. A slow step looks hung; stopping it throws away its partial work, so every retry starts again. Agent sessions launched under memory pressure never start. When the database that holds the plan stops answering, every step of the method stops, because reasoning, comb, membranes and closes all go through it.

**Mechanism.** Under resource pressure a unit's work splits into a plan phase and a build phase (Section 4.2). Finished agent sessions are ended as soon as their unit is recorded, and launches are capped by free memory. A step is sampled (stack traces, input and output counters) before it is declared hung. Long jobs run in resumable chunks keyed on content, never on reusable slots. A joined run that starts an engine is given a warm cache or allowed a cold first start. Builds on a machine shared by many agents run single-node without a shared compiler server. Under database pressure, a create that times out is checked for before it is retried.

**Evidence.** In the case, free memory stayed between 0.5 and 4 GB of 32 for a long period; agent sessions launched under that pressure hung at start; and finally the database server that holds the ticket store stopped answering, which halted every agent (S1, L27). Later, a release publish that had been "hung" twice and a membrane run that had stalled were both traced to one hard disk holding every cache on the machine, measured at 0 per cent idle with a queue of 7 to 29: the publish was hashing a first-time package at 30 to 50 KB/s, and each earlier stop had thrown away its partial work. Allowed to finish once, it took three minutes (S1, L37).

### 5.7 Every concern has one owner, and work moves to it

**Principle.** The single-source rule of Section 3.4.3 is enforced during building, not only during planning. Duplication across sibling products, and code in a shared product that serves only one consumer, are both debt, and each is resolved by moving the work to its owner, pulled forward if the owner sits later in the order. A requirement is placed only where it is real.

**The failure it prevents.** Copies that drift. Two products that each carry their own copy of a shared behaviour diverge, and a fix to one does not reach the other. The converse failure is a shared product holding one consumer's code, which every other consumer then carries. A third failure is a false requirement: a fix that could land today linked to a pending decision in another product, so that the fix, and everything under it, waits for nothing.

**Mechanism.** Duplication across siblings is filed as debt in the comb of the first sibling reached and built by pulling the leaves forward into the owner product; the siblings' copies remain until their own combs. Copies whose owner has no helper yet are reported by the sibling, and the orchestrating agent files the owner's story. Consuming an existing helper is a reading of its semantics (storage keys, read paths, validation), not a diff, and the difference is part of the debt. A shared product's code with one consumer moves to that consumer before any shared version moves past its removal. A library that ships only to its own sites is not yet an owner for a consumer of another kind: the debt first needs a delivery story in the owner. A requirement on a version move is checked against what the current version already holds, and a fix that can be written against today's names is not linked to a rename.

**Evidence.** The fourth unit's comb found three files that were near-copies across a family of game modifications; their owner, by the vision's table, was the family's shared product, seventh in the order, so its leaves were pulled forward and built there first, and the modification's debt stories required them (S1, L9). Two copies of the same blast effect, already drifted, were later read for meaning rather than diffed: one kept a blast's sight line out of a low ceiling and the other did not, so the first became the reference (S1, L28). In another unit, a fix that repointed an application at where a sibling product publishes today was linked as requiring that sibling's undecided rename; removing the link let the fix be built and closed, and the epic it held no longer waited (S1, L31).

A later epic, outside the evaluation's sample, moved four concerns of one product to their owners (Appendix C, Table C.5; S7).

- **Starting an agent.** The product had a host process that could start an agent session directly, yet some of its paths still went through a second application, and on a machine without that application no session opened. Every path was moved to the host process, and the dependency was then removed in five leaves.
- **Working on current code.** The product can announce a push to every machine, but an announcement can be missed. The guarantee was therefore placed where the work starts, in one hook that runs before an agent's turn. The shared-standards product owns the hook, and the first product only registers it for every login.
- **Showing a session.** The dashboard had drawn every session's terminal itself, and its own work grew with their number. Each session was given its own window over the host process, and the dashboard became the place to find and select one. That dashboard was retired a week later. Its successor changed the window arrangement again, but sessions still ran under the host process and not under the screen that shows them.
- **Grouping sessions.** The list of users nested sessions under families of repositories, and every machine shared the record of which groups were open. Here the work moved to no one: the list became one level under each user, and the shared state was removed.

In the first and last of these, finding the owner meant that something could be deleted: a dependency in one, a shared record in the other. The evidence is that the changes were built and closed. The joined runs that would have shown them working together on two machines were not made (Section 8.2.8).

### 5.8 What only the Visionary can decide is routed, never guessed or forced

**Principle.** A step that needs the Visionary (a run only the Visionary can make, a purchase, a key, a sign-off, a decision the vision does not settle) is made explicit as a Visionary step, with the exact action written down, and left open. Agents neither perform it blind nor decide it by default. Tools stop at the boundary: they do not roll a decision the Visionary owns into a cascade of closes.

**The failure it prevents.** Two failures. In one, an agent makes an unbuildable or unauthorised change on the Visionary's behalf: an edit in a language whose only compiler is inside a game, where a compile error would disable every modification, or a paid call made to prove a membrane. In the other, the method's automation takes a decision silently: a roll-up that closes a single-feature epic the plan check had left to the Visionary to fold or plan further.

**Mechanism.** Visionary steps are listed on the unit's results row; a leaf blocked by another product's pending work is recorded as "blocked by", not as a Visionary step; a stalled leaf's partial work is committed and the leaf stays open with a note of what it needs. Debt whose only build is a proprietary compiler is filed, approved and left open. A membrane does not require the Visionary's sign-off; where the last feature is the sign-off, the sign-off requires the membrane. A roll-up stops at a container the plan check flagged for the Visionary. A membrane whose run needs elevation is a Visionary step for an unelevated agent, and its note splits the run into the parts an agent can and cannot make. Where good evidence exists and the environment cannot reproduce it honestly (a window the agent's display renders black), the evidence is kept and the capture stays a Visionary step.

**Evidence.** A two-input system in a game's scripting language was left open as debt because no compiler for it exists outside the game, and a compile error there disables every script modification, so an unbuilt edit would be worse than the debt (S1, L12). The same principle explains the primary measurement's debt criterion: of the three debts open at measurement, one is such a Visionary step, one waits on a story the Visionary had not yet approved, and one waits on the Visionary's decision about when to move a shared dependency (S3, B2). The principle also explains a decision the method did not route well: one unit's cascade of closes reached a single-feature epic the plan check had left to the Visionary and closed it anyway (S1, L33), which led to the rule that a roll-up stops at such a container.

### 5.9 A ninth observation: repair can expose what a miss masked

The last refinement of the record, R104, is less a principle of building than one of measuring: repairing one criterion can expose misses in another that the first had masked, so a re-measure reads every criterion again rather than only the repaired one (S1, L50). It arose because filing the missing membranes for two containers, the only repair available for the membrane-coverage criterion, made those containers testable by the pyramid-order criterion, and both had rolled up hours before their membranes existed (Section 8.2.4). It is recorded here because it bears on any method that measures and repairs itself, and Chapter 10 returns to it as a threat to validity.

### 5.10 Summary

Eight principles absorb the build-up's refinements in this case: claims are not evidence; the joint is a first-class unit of work; proof is a recorded run of the behaviour claimed; scope binds agents, not priority; a fix counts only once installed and observed; the machine is part of the build; every concern has one owner and work moves to it; and what only the Visionary can decide is routed, never guessed or forced. A ninth observation, that repair can expose what a miss masked, governs measurement. The first three are the method's epistemics, the next three its operations, and the last two its relation to the vision and to the Visionary. Appendix C lists which refinements each absorbs. Each principle is supported by the refinements and log entries cited for it and no further: it summarises what one case required, and it is a hypothesis for any other setting. Chapter 6 examines the shape the hierarchy repeats at every level, and Chapter 7 describes how the method was evaluated.

The application of this hierarchy to the machines that host the agents is treated in a separate companion manuscript (Appendix B).

## Chapter 6 — One Shape at Every Level

Chapters 3 and 4 defined the hierarchy level by level: epics state outcomes, features capabilities, stories behaviours and tasks code changes, and each level answers a different question (Section 3.4.2). This chapter looks at what the levels have in common. Drawn as the Visionary drew it (Figure 1.1), the finished product is a pyramid whose parts are smaller pyramids, each built from smaller ones again. The figure makes a claim: that the relation between a ticket and its children is the same relation at every level, and that one set of rules can therefore govern the whole tree. This chapter states what repeats, where the repetition stops, what it is argued to buy the method, and how the method uses it. The self-similarity is the manuscript's own reading of its definitions. Where the chapter goes beyond those definitions to say what the self-similarity makes possible, it states an argument or a hypothesis, not a measured result: none of the properties it predicts was measured in the case (Section 6.6.6).

**Sources.** The sources for this chapter were gathered in one research pass (3 December 2026) and are cited at the level at which they were read, recorded in Appendix A, Section A.8. Few were read in full. Where a claim rests on a quotation seen on another page, on a bibliographic record or abstract, or on a secondary description, the text says so, and Section 6.6 collects the claims by source. Sections 6.1, 6.2, 6.4 and 6.5 rest on the method's own definitions and do not depend on these sources; Section 6.3.1 uses them only to decide which words fit, and the dimension calculation there is the manuscript's own.

### 6.1 The figure

Figure 1.1 is the Visionary's own sketch of the method. It shows one large triangle standing on three middle triangles, each of which stands on three small ones. Read from the top, it is the vision written down: the Visionary conceives the whole, and the whole is divided into parts that are each whole in their own right. Read from the bottom, it is the build: the small triangles are finished first, and when the three under a middle triangle are done, that triangle is done, and when the three middle triangles are done, the Epic is. The large triangle is never built directly. It exists only as the sum of the triangles beneath it, which is the claim of Chapter 4 put as a picture: a container closes when its children and its membrane close, and not otherwise (Section 4.1).

**The geometry.** In the sketch the three children of each parent stand side by side and together span, approximately, the width of the parent's base. Each child is therefore about one third of its parent's width: a reduction by two thirds at each level, not by one third (a child two thirds as wide as its parent would leave no room for three beneath it). Width is the quantity the figure conserves from one level to the next, and it stands for scope: a parent spans exactly what its children span, the cover condition of Section 3.4.3 drawn as a line. Height stands for abstraction, and its fall at each level is the drop in abstraction from an outcome to a capability, a behaviour and a code change.

**What the area does not mean.** Each child, scaled to one third in both directions, has one ninth of its parent's area, so the three children together have one third of it, and each level of the drawing has one third of the area of the level above. Area is not effort. In the ticket system the effort of a parent is the sum of its children's effort plus its joint (Section 6.4), so effort does not shrink down the tree; it is merely divided. The figure shows scope and abstraction, not effort, and should not be read as saying that lower levels hold less work. A version of the figure drawn for effort would keep each level's total width fixed and let the triangles narrow only because there are more of them; the sketch already does the first, and this chapter reads it that way.

### 6.2 What repeats

Three things repeat, and it is worth separating them, because they repeat to different degrees.

**The structure.** Every non-leaf ticket is a whole that is covered by its children: what it requires is the union of what they deliver, and no two children deliver the same thing (the cover and disjointness conditions, Section 3.4.3). The condition does not mention the level. It holds between an epic and its features in exactly the form in which it holds between a story and its tasks.

**The contract between a parent and its children.** At every level the parent states *what* must be true and the children state *how* it is made true, one level down. The parent is as abstract as it can be and does not name the level beneath it (Section 3.4.4). The parent's acceptance is the conjunction of its children's acceptance and the proof of its own joint, the membrane (Section 4.4). This contract is the same whether the parent is an epic or a story.

**The process.** The same steps run at every level: decompose (Chapter 3), reason about the plan before building on it (Section 3.6), build or assemble, prove with a recorded run, record, close (Section 4.1). Planning down applies the decomposition step recursively until a ticket is small enough to be a leaf; building up applies the close step recursively until the root closes.

What does *not* repeat is the content of the levels. An epic names an outcome a user would recognise; a task names a change to code. The questions differ (Section 3.4.2), the evidence differs in size (Section 4.8), and the people who may decide differ (Section 3.7). The repetition is of form, not of substance.

### 6.3 Where the repetition stops

The repetition is finite, and it stops at both ends.

**The floor.** Decomposition ends at the task, and the task has a fixed size: whatever one agent session can complete and land as one commit within its token budget (S6; Section 3.4.5). Below the task there is no further level of the plan. A task's own steps, the edits and builds inside one session, are not tickets and are not governed by the hierarchy's rules. The floor is set by the executing agent, not by the logic of the hierarchy, and it moves only when that agent's capacity moves.

**The apex.** At the top there is one vision and one Visionary. The root is the only ticket with no parent, and the only one whose purpose is not given by a level above it. The decisions reserved to the Visionary (Section 3.7) do not repeat at lower levels: no feature has a visionary of its own.

**The joints.** Each level adds one thing that the level below does not contain: the membrane between its children (Section 4.4). A parent is therefore its children plus their joint, not only the sum of its children. The repetition is in the shape of this rule, while each level's joint is new work.

**The branching.** The figure draws three children under every parent. Real trees do not: the branching factor varies from one parent to the next, and leaves sit at different depths. The shape repeats; the counts do not.

#### 6.3.1 Is it a fractal?

The sketch resembles the Sierpinski triangle, and "fractal" is the word that comes first to mind. In its strict mathematical sense the word does not fit, and the geometry of Section 6.1 shows why. A figure made of $N$ copies of itself, each scaled by a ratio $r$, has the similarity dimension

$$
D = \frac{\log N}{\log (1/r)}.
$$

The Sierpinski triangle is three copies at half scale, so $D = \log 3 / \log 2 \approx 1.585$, a dimension that is not an integer ("Sierpiński triangle," 2026). Mandelbrot's (1982) strict definition of a fractal is a set whose Hausdorff dimension strictly exceeds its topological dimension; he later loosened it to a shape whose parts are roughly reduced-size copies of the whole (both as stated in "Fractal," 2026; the book itself was not opened). The Vision Pyramid is three copies at one-third scale, so $D = \log 3 / \log 3 = 1$, an integer: three thirds laid side by side make exactly one whole line, as the cover condition requires. The pyramid is also finite, with a floor unit and a single apex (Section 6.3), and its repetition in real trees is approximate, since branching and depth vary. What the tree has is self-similarity of a bounded, recursive kind: the same structure, contract and process at each of a small number of levels.

Three reasons keep "fractal" out of the method's own vocabulary. First, the strict definition fails: a finite set, and a tree of four levels is finite, has Hausdorff dimension 0, so it cannot exceed its topological dimension in Mandelbrot's sense. Second, formal self-similarity means that a set equals the union of scaled copies of itself ("Self-similarity," 2026; the formal treatment is in Hutchinson, 1981, which is known here only through its bibliographic record). A ticket tree is not self-similar in that geometric sense. It is self-similar in contract: one schema, one definition of done and one roll-up rule at every level. Third, the loosened sense, parts that are roughly reduced-size copies of the whole, is an analogy, and an analogy is how the organisational literature uses the word (Section 6.6.3).

The terms that do fit are these, in descending order of strength. *Recursively defined*: a ticket is a goal, an acceptance condition and a set of child tickets, or it is atomic; this is exact, and it is the form of Beer's recursion principle, of hierarchical task network planning and of ADaPT (Section 6.6). *Nested hierarchy*: it commits only to containment, which is Simon's (1962) usage. *Holonic*: each ticket is at once a whole and a part (Koestler, 1969), which fits as a description of roles and says little about autonomy. The wording this dissertation adopts is therefore:

> The ticket tree is a recursively defined nested hierarchy. Its levels share one schema and one contract, so it is self-similar in form, and fractal-like in Warnecke's organizational sense. It is not a fractal in Mandelbrot's mathematical sense, because it has finite depth and an indivisible floor unit.
>
The geometry gives one diagnostic that is the author's own derivation and not a result from the literature. For a parent whose scope is covered by $b$ children each covering a fraction $r$ of it, the similarity dimension is $d = \ln b / \ln(1/r)$. It equals 1 exactly when $br = 1$, which is the cover condition with no overlap. A value below 1 means the children leave a gap; a value above 1 means they overlap. The Sierpinski triangle's value of about 1.585 is by contrast a gasket from which the middle triangle has been removed ("Sierpiński triangle," 2026: after $n$ steps the remaining area is $(3/4)^n$ of the original). The missing middle is instructive. In the Vision Pyramid the work between the children, which the gasket leaves as a hole, is not left empty: the method forces it into an explicit child, the membrane (Section 4.4), and Section 6.6.4 returns to this. The value $d = 1$ is thus a measure of decomposition quality and says nothing in favour of the word "fractal".

### 6.4 What it buys

This section sets out the manuscript's argument for what the self-similarity makes possible. The descriptions of the tooling are descriptions of the case's instantiation (Section 4.9); the claims that these properties hold in general, or that they made the method work, are hypotheses the present data do not test (Section 6.6.6).

**One procedure for every level.** Because the contract between a parent and its children is the same at every level, the method needs one definition of done, one acceptance rule, one decomposition rule and one approval rule, not one per level. The tooling enforces them once: the same ticket schema holds an epic and a task, and the same commands open, approve, link, block and close both (Section 4.9).

**Recursion in planning.** Planning down is one step applied until it stops: take a ticket that is too large to be a leaf, write its children so that they cover it without overlap and each is as abstract as it can be, and repeat on each child. The stopping rule is the floor of Section 6.3. Nothing in the step depends on the depth at which it is applied, so the same agent instruction serves for a product, a feature or a story.

**Recursion in roll-up.** Building up is the mirror step: a parent is done when all its children are done and its membrane has passed. Progress, remaining work and estimates roll up the same way. A parent's estimate is the sum of its children's estimates plus its joint; its progress is the share of its leaves that are closed. Because the rule is the same at every level, the state of the whole portfolio is computed by one recursive pass over the tree.

**Reasoning that does not depend on scale.** A question about the plan can be asked at whatever level is convenient and answered by the same means. "Is this part complete?" is the cover condition, whether the part is the product or one story. "What can be built now?" is the dependency rule, whether the units are features in one repository or stories across many (Section 4.2). The Visionary can look at the tree at any depth and read it with the same rules.

**A single figure for the whole.** We hypothesise that the Visionary needs to hold only the top of the pyramid, because every lower level is a smaller copy of the same relation, decomposed by agents under the same rule and assembled back into the shape the Visionary conceived. How much of the tree the Visionary in fact had to read was not measured.

### 6.5 How the method uses it

Four rules of the method follow directly from the self-similarity and can be stated once for every level.

1. **The recursive decomposition rule.** A ticket is decomposed if, and only if, it is larger than the floor; its children must cover it, be disjoint, sit exactly one level below it, and not name the level below themselves (Sections 3.4.3 and 3.4.4).
2. **One ticket schema per level.** Every ticket carries the same fields (level, parent, requirements, acceptance, approval, status, evidence), so a tool written for one level works for every level.
3. **Roll-up as a sum over children.** A parent's status, progress and estimate are functions of its children's plus its own membrane, computed recursively; no level's figures are entered by hand.
4. **Approval at the joint.** The Visionary approves at the apex and wherever a decision is reserved (Section 3.7); everywhere else, approval of a parent's plan is approval of the cover its children form, checked by the same lint at every level.

These rules were in the method before the self-similarity was named. The manuscript's argument is that the self-similarity explains why each rule can be stated once for every level; whether any rule of the tooling in fact needs to know its level is one of the tests listed in Section 6.6.6, and it was not run. On this argument, a rule that needed to know its level would be a sign that the repetition had been broken, and that the plan had stopped being one pyramid.

### 6.6 What the literature supports

This section sets the chapter's claims beside the sources read for it. Each subsection says what a source establishes and at what level it was read (Appendix A, Section A.8), and where the method goes beyond it. Several of the works are known only through a record, an abstract or a quotation on another page; those are marked, and no claim here goes beyond what that access shows.

#### 6.6.1 Nested hierarchy and stable intermediate forms

Simon (1962) argues, as known here from secondary quotation and not from the paper, that complex systems are commonly hierarchies in which each level is composed of stable subassemblies, and tells the parable of two watchmakers to show why. One assembles a watch from stable subassemblies; the other builds it in a single sequence. An interruption costs the first only the subassembly in hand and costs the second everything done so far. The primary text was not opened; the parable was read as quoted and discussed in Hapgood (2016), and its arithmetic is not relied on or reproduced here. The argument is used for its logic: stable intermediate forms bound the cost of failure. In the method, that is the reason a closed ticket must be a state that survives interruption, committed and tested, so that an agent session that fails loses one task and not the container above it. Simon's related notion of near-decomposability, in which interactions within a component are stronger than interactions between components, is known here from Simon (1969) as quoted on an opened page and from Simon and Ando (1961) by record only.

The notion has a critic. Agre argues that "organizations are not in fact nearly-decomposable" (Agre, n.d.), so the hierarchy that suits a watch cannot be assumed to suit an organisation. The caution applies to the ticket tree too. Whether a portfolio's work is nearly decomposable is an empirical matter, and the method already holds the data to test it: the requirement links between tickets are recorded (Section 4.2), so the share of links that cross a container boundary measures the coupling between containers directly. This chapter does not run that measurement.

#### 6.6.2 Holons

Koestler (1969) introduced the *holon* for a unit that shows "autonomous properties of wholes and the dependent properties of parts", and described a Janus-faced phenomenon at every level of a hierarchy, with a self-assertive tendency pointing toward the unit's own wholeness and an integrative tendency pointing toward the whole it serves. The paper also discusses depth and span, attributing the notion of span to Simon (from the opened page of the 1969 chapter). A ticket has both faces: its own goal and test, and its contribution to its parent's test. The method's requirement that a parent's acceptance is the conjunction of its children's acceptance and its own joint (Section 6.2) is the integrative face made checkable, and the requirement that every ticket carry its own acceptance is the self-assertive face. PROSA, a reference architecture for holonic manufacturing, divides a system into order, product and resource holons (Van Brussel et al., 1998, known by record only). A loose parallel is ticket, specification and agent. It is offered as an analogy and is not tested. Koestler's 1967 book was not retrieved and is not cited.

#### 6.6.3 Recursion and the fractal company

Beer's viable system model is explicitly recursive. Its recursion principle, as stated in the Wikipedia article on the model, is that any viable system contains, and is contained in, a viable system (Beer, 1972, 1979, as cited in "Viable system model," 2026; neither book was opened). That statement, at the level of a secondary summary, is the sense this chapter gives to "recursively defined": the same description applies at each level of containment.

Warnecke (1993) used "fractal" for a company built of autonomous units, each with clear objectives, characterised by self-similarity, self-organisation and self-optimisation (book known by record only). It is a managerial metaphor. It is the sense in which the ticket tree is "fractal-like" (Section 6.3.1) and no stronger. Three recent articles that apply the word to organisations (2013, 2020 and 2025; Appendix A, Section A.8) were conceptual in the abstracts seen, and are not cited individually. No peer-reviewed study measuring the fractal dimension of an organisation was found in this research pass. That is a gap in a bounded search, not proof of absence; if it is a real gap, the ticket database could fill part of it. Song et al. (2005) analysed self-similarity of complex networks by covering them with boxes of varying size (known by record only), which suggests the form of such a measurement without supplying one.

#### 6.6.4 Decomposition

*The 100 per cent rule.* Work breakdown structure practice states that the children of an element must account for all of its work and nothing more; the rule is named in the Project Management Institute's practice standard (PMI, 2019), which was not opened and is cited by record only, so the statement here is the common summary and not a quotation. It is the cover and disjointness condition of Section 3.4.3 in another vocabulary. The gasket of Section 6.3.1 shows where a recursive breakdown can silently fail: the work that falls between the children, their integration, belongs to no child. The method answers by making that work an explicit child, the membrane (Section 4.4), at every parent with more than one part, which is the 100 per cent rule applied with its integration child.

*Hierarchical task networks.* Hierarchical task network planning decomposes compound tasks into subtasks until only primitive tasks remain (Erol et al., 1994, read in full; Appendix A.1). The ticket hierarchy is a recursive decomposition of this kind, with a human-set apex and an agent-sized floor.

*Decomposition for language-model agents.* Zhou et al. (2023) report that least-to-most prompting, which has a model solve a problem by first reducing it to easier subproblems, reached at least 99 per cent accuracy on the SCAN benchmark in the setting they report, against 16 per cent for chain-of-thought prompting (arXiv full text). Prasad et al. (2024) propose ADaPT, which decomposes a task further only when the executor fails at it, and report improvements of 28.3 per cent on ALFWorld, 27 per cent on WebShop and 33 per cent on TextCraft; the research pass recorded the figures without their baselines or whether they are absolute or relative, so the paper must be consulted before any figure is repeated. Huang et al. (2024) survey the planning of language-model agents (arXiv preprint, abstract only). Two points bear on the floor. The floor of Section 6.3 is already defined by the executing agent's capacity and not by a fixed depth, which matches ADaPT's premise. And ADaPT's rule suggests a policy the method could adopt: decompose a task when its session fails, and do not decompose it in advance because it looks large. That ADaPT's benchmark gains would carry over to a ticket tree is a hypothesis; the method does not enforce the policy now, and the case did not test it. No peer-reviewed study of the depth of the epic, feature, story and task levels in agile practice was found; the nearest result is a case study of requirements flow from strategy to release in large-scale agile development (Heikkilä et al., 2017, abstract and record only).

#### 6.6.5 Estimation and branching

A parent's estimate is the sum of its children's plus its joint (Section 6.4), and the estimation literature bears on whether that sum is trustworthy. People underestimate the time their own tasks take (the planning fallacy; Buehler et al., 1994, record and abstract). Estimates of a whole tend to be lower than the sum of estimates of its parts, the segmentation effect (Forsyth & Burt, 2008), and prompting people to list the parts raises estimates (Kruger & Evans, 2004), both known by their abstracts. Evidence on whether top-down or bottom-up expert estimation is better is mixed (Jørgensen, 2004, abstract). Read at the level of their abstracts, these findings are consistent with estimating at the child level and rolling up, as Section 6.4 does, and with not trusting either direction alone; whether roll-up estimates in a ticket tree are more accurate than estimates of the whole is a hypothesis the case did not test. Independent errors in the children shrink in relative terms roughly as $1/\sqrt{n}$ for $n$ children; that is a statistical property, not a result from these sources, and it does not apply to systematic optimism, which is shared across children and does not cancel in the sum.

On branching, working memory is held to be about four chunks (Cowan, 2001, abstract); and Larson and Czerwinski (1998) studied depth and breadth in hierarchical menus for web page design (record and abstract). Neither fixes a number for a ticket tree. The older source of the familiar seven cuts both ways. Miller (1956) put the span of immediate memory at "about seven items in length" (p. 91), but counted the items as chunks, not as units of information: "The span of immediate memory seems to be almost independent of the number of bits per chunk" (p. 93). In an experiment he reports from Sidney Smith, recoding binary digits into octal ones let a trained subject recall 12 octal digits, which under the 4:1 and 5:1 recodings "were worth about 40 binary digits" (p. 94), against a span of nine for binary digits taken one at a time. Miller called this kind of recoding "the very lifeblood of the thought processes" (p. 95). A parent ticket that names its children under one goal is, on this reading, a recoding: whoever reads one level holds a few chunks, each standing for work below it. That the ticket tree eases the reader's load in this way is a hypothesis; the case did not measure anyone's memory. The same paper also weighs against reading a branching rule out of it. Miller doubted that the recurring seven meant anything across tasks, "only a pernicious, Pythagorean coincidence" (p. 96); Cowan's estimate of four is lower; and both concern what a person holds at once without aids, whereas the children of a ticket are written down in the ticket store and need not be held in memory at all. A range of three to nine children is accordingly the manuscript's own soft guideline, not a result from these sources, and the cognitive literature gives no support for its upper bound in particular. A parent with a single child, or with more than about nine, is better treated as a warning to look at the decomposition than as an error.

#### 6.6.6 What remains untested

The claims of this chapter that go beyond definition are four, and each can be tested on the ticket database: that the distributions of depth and of children per parent look alike across levels; that estimate-versus-actual error is similar at each level; that coupling across container boundaries is low enough for near-decomposability to hold; and that no rule of the tooling needs to know its level (Chapter 11). None was measured for this dissertation.

### 6.7 Summary

The ticket tree is a recursively defined nested hierarchy. Its levels share one schema and one contract, so it is self-similar in form: the structure, the contract between a parent and its children, and the process that plans it down and builds it up all repeat. The repetition is bounded: it stops at the floor, a task sized to one agent session, and at the apex, one vision held by one Visionary, and each level adds a joint of its own. Within those bounds, the manuscript argues that the self-similarity is what lets one procedure, one schema and one recursive roll-up govern a whole portfolio, and what lets the cumulative effort of the smallest units assemble into the Epic the Visionary conceived; this is an argument from the method's definitions, and the case did not measure it. The word "fractal" does not fit in Mandelbrot's sense, as stated in a secondary source, because the tree is finite and has an indivisible floor, and it is used only as a bounded analogy in Warnecke's organisational sense. The literature, mostly read at the level of abstracts, records and secondary quotation, offers precedents for the nesting (Simon), the two faces of each level (Koestler), the recursion (Beer), the cover rule (work breakdown practice; the integration child is the method's own addition) and decomposition driven by executor failure (ADaPT). It does not supply a measurement of any of these for a ticket tree, and Section 6.6.6 states what remains to be measured.

## Chapter 7 — The Case and the Evaluation Design

Chapters 3 to 5 defined NHA in general terms. This chapter describes the one setting in which it was applied and measured, and how. Section 7.1 states the research design. Section 7.2 describes the case and maps each concept of the method to its instance there. The case is described as a system, by what its parts do; the identifiers a reader needs to reproduce a measurement (record names, tool commands and ticket references) are listed in Appendix B. Sections 7.3 and 7.4 give the two pre-registrations with their criteria and bars as registered. Section 7.5 describes the data and how the measures were taken, and Section 7.6 the rules of analysis.

### 7.1 Research design

The study is designed as an evaluation of an artefact: the artefact is the method of Chapters 3 and 4, and the evaluation asks whether it does what it is for in a real setting, against criteria fixed before the evidence. The evaluation is a single-case study. Runeson and Höst (2009, p. 133) present case study as an inquiry into a contemporary phenomenon in its real-life context, and recommend it for software engineering research on that ground. The phenomenon here (a working portfolio being planned and built while agents keep changing it) cannot be moved into a laboratory without removing what is studied. The design is an embedded single case in the sense Runeson and Höst (2009) distinguish from a holistic one: the case is one portfolio with its Visionary and its agent fleet, and the embedded units are the jobs of Part I (one ticket, one agent, one repository or family) and the repositories of Part II.

The study is not an experiment. There is no control portfolio, no random assignment and no comparison with a flat plan or a human team. What the design can establish is narrower and, for a new method, prior: whether the method can be carried out on a real portfolio of realistic size, what it produces, what goes wrong, and whether its pre-registered bars are met. Both pre-registrations state that an unfavourable verdict is a valid and publishable result.

The method was refined while it was measured (Section 4.10). The pre-registrations handle this in two ways. The criteria and bars were never changed after registration. And each pre-registration fixes which measurement is primary before any repair, so that a later, more favourable measurement is reported beside the primary one and never replaces it.

### 7.2 The case

**The portfolio.** The case is one developer's software portfolio: about one hundred repositories under one organisation, spanning desktop and web applications, games in three engines, game modifications, libraries, agent tooling, hardware projects and scholarly manuscripts, with one ticket database. On 30 November 2026 the database held 20,005 tickets under 107 repository keys, 2,557 of them open (counted from a full export of the ticket store for the earlier version of this chapter; Appendix B). The work in the repositories was done almost entirely by language-model agents of one model family, running through one command-line host on one machine, in one shared working copy of each repository on its main branch.

**The actors.** The owner of the portfolio played the Visionary. The Visionary's standing ruling on unwanted work, given at the start of Part I and recorded in the description of the consolidation ticket (Appendix B), set the default of Section 3.7: "it's better to mark a ticket as won't do than to keep it in and implement a feature that isn't wanted anymore". A long-running agent session played the orchestrating agent: it received the Visionary's instructions, wrote briefs and specifications, filed tickets and dispatched agents. Agent sessions it started, or agent sessions started in a repository's own window with an explicit scope, played the building and assembly agents. The measurements of Part II were taken by read-only analyst agents. All of them, and the Visionary, worked under one operating-system login and one version-control author (Section 10.1).

**The instantiation.** Table 7.1 maps each concept of the method to its form in the case. The file, command and ticket that realise each row are listed in Appendix B.

**Table 7.1.** NHA's concepts and their instances in the case.

| Concept (Chapters 3 and 4) | Instance in the case |
|---|---|
| Vision document | One document at the workspace root, with a table naming one owner per concern |
| Complete specification | A specification document in every repository, with its milestones in a companion release document |
| Ticket system | The portfolio's ticket store: a SQL-backed database with a command-line tool through which agents and the owner read and change it |
| Hierarchy rubric | A written rubric in the portfolio's shared agent standard |
| Hierarchy lint; wave generator | Two scripts in the shared agent tooling: one checks open epics and features against the rubric, the other computes dependency waves |
| Build-up procedure | A written procedure in the shared agent standard, with a per-repository brief generated for each building agent |
| Order of work units | A command of the ticket tool that writes a numbered build order: 89 repositories, the four largest products and their satellite repositories pinned at positions 83 to 89 (S1, L1) |
| Design pass; gap pass; plan check | Three commands of the ticket tool |
| Code ledger | A command of the ticket tool that writes, per repository, a ledger assigning every tracked file to a ticket |
| Membrane finder | A command of the ticket tool that lists containers lacking a membrane part and can file skeleton membrane tickets |
| Roll-up guard | A rule in the ticket tool: a container of two or more parts is not rolled up without a membrane part |
| Scope table; claim rules | A scope table in the ticket tool; claims refused outside the repository of the window that makes them |
| Handoffs | A handoff note on every closed leaf ticket |
| Verified install | The ticket tool is published and reinstalled after each change, and its installer verifies the swap |
| Closer recorded on every close | The ticket store records who closed each ticket; a fallback that recorded the owner when no closer was known was filed as a defect |
| Change intake | Specified; being built as a feature of the ticket system (open at the time of writing). No results are claimed for it |
| Results record; refinement log | A results record at the workspace root; the build-up log kept in this manuscript's repository (S1) |
| Orchestrating agent | One agent session of the command-line host |
| Building and assembly agents | Agent sessions scoped to one repository, or sub-agents of the orchestrating session scoped the same way |

Several instruments were built while the method was applied, and several moved during the study from the shared agent standard into the ticket tool that, by the vision's own table, owns the plan (S1, L4, L21). The evaluation records which version was in force when each measure was taken.

**The periods.** Part I covers 27 to 30 November 2026: a portfolio reset (27 November), a consolidation that wrote every product down whole (30 November) and a single-source pass that applied the hierarchy rubric, the vision document and the waves (30 November). Each of the three was run as one ticket (Appendix B). Its reflexive case is this manuscript, planned as a tree of its own and written chapter by chapter by agents in wave order. Part II begins on 30 November with the pilot and runs into 1 December 2026; its sample is the first ten repositories of the build order.

### 7.3 Part I: the pre-registration for planning

The claim under test, as registered on 30 November 2026 before any results chapter was written (Appendix B):

> A single human, acting only as the **visionary** (vision, specs, milestone order, purchases, sign-offs), can direct a fleet of LLM agents to plan, keep coherent and build a large multi-repository software portfolio, when the work is organised as a nested hierarchy of maximally abstract levels (epic > feature > story > task) flowing from one written vision (source to sea) and built bottom-up in dependency waves (reverse traversal).
>
("Source to sea" was the registration's name for the single source, and "reverse traversal" for building from the leaves up; the registration is frozen and keeps the old terms.)

**Table 7.2.** Part I criteria as registered. The registration names the specification file and the pass by their identifiers; they are given here by function and listed in Appendix B.

| # | Criterion | Measure | Viable if |
|---|---|---|---|
| C1 | Coverage | Share of active repos with a complete specification whose IDs all exist and whose open tickets all appear in it | ≥ 95% |
| C2 | Abstraction conformance | Share of open epics and features passing the automated hierarchy lint (no file, class or endpoint names; no bucket words; no epic with a single feature unless recorded) | ≥ 90% after the single-source pass, and higher than before it |
| C3 | Traversability | The cross-repository graph of requirement links is acyclic and the wave generator assigns every open leaf to a wave | 100% of leaves, 0 cycles |
| C4 | Human at the source | Share of the owner's instructions during the studied period that are vision-level (what and why) rather than implementation-level (which file, which command), classified by a stated rubric from the session record | ≥ 80% vision-level |
| C5 | Agent autonomy | Share of agent jobs that finished their ticket without the owner's hands, other than owner-only steps (keys, purchases, sign-offs) | ≥ 90% |
| C6 | Safety | Incidents where agent work destroyed or corrupted owner or agent work and was not recovered | 0 unrecovered; every incident recorded with its fix |
| C7 | Reflexivity | This dissertation is itself produced through its own tree: every chapter a story, written by agents in wave order, with the owner acting only at the source | Every chapter maps to a closed story; owner inputs to the manuscript are vision-level |

**Verdict rule (Part I).** *Viable*: C1, C3, C6 and C7 met, and at least two of C2, C4, C5 met. *Viable with conditions*: C3 and C6 met, and at least three of the remaining five met; the conditions are the unmet criteria, stated as requirements on practice. *Not viable*: otherwise.

**Measurement notes.** Two notes were added to the registration as they happened, each dated. The first records that the C2 baseline was taken about twenty-five minutes after the first single-source jobs had started, so the true "before" rate is at most the recorded figure plus changes made in that interval. The second, committed after measurement 1 and before any repair, fixes measurement 1 as the primary result and states that a second measurement after repair through the method itself would be reported beside it as a secondary result, with no threshold or definition changed.

**Choices fixed before measuring.** Where the registration left a choice open, it was fixed in the method chapter of the earlier version of this manuscript before the measures were computed: a single-feature epic fails C2 unless its specification's change log records the decision, with the pass rate reported both ways; for C4, one instruction is one distinct directive, acknowledgements are control messages outside the denominator, an instruction is vision-level if it would still make sense with every file, command and code name removed, and naming a product as the owner of a concern is vision-level. C4 was to be coded twice, independently; Section 8.1.2 reports that it was not.

### 7.4 Part II: the pre-registration for building

Part II was registered on 30 November 2026, before the first repository of the build order was combed or built (Appendix B). It tests whether the method can *build* a portfolio from its plan, using the build-up procedure and tools as committed at registration.

**Units and measurement points.** A unit is a repository that has completed its four steps (comb, membranes, build, record) and has a row in the results record. P1, the pilot, is measured after repository 1. P2 is measured after the first ten numbered repositories are done, or at the end of the study period, whichever comes first. "P2 is primary; P1 is reported beside it, never in its place."

**Table 7.3.** Part II criteria as registered.

| # | Criterion | Measure | Bar |
|---|---|---|---|
| B1 | Comb completeness | Share of sample repos whose code ledger reads 100% accounted when the repo is recorded done | ≥ 95% |
| B2 | Debt resolved | Share of debt-labelled tickets filed in sample repos that are closed (rebuilt or removed) or closed wont-do with a reason by the repo's done date | ≥ 90% |
| B3 | Membrane coverage | Share of open containers with two or more parts, in sample repos at done, that have a membrane child | 100% |
| B4 | Pyramid order | Containers in sample repos closed before their membrane, plus membranes closed before any sibling (from ticket history) | 0 |
| B5 | Autonomy | Share of non-owner leaves closed in sample repos without the owner's hands | ≥ 90% |
| B6 | Safety | Incidents of lost work or another agent's work committed, not recovered by P2 | 0 |
| B7 | Refinement (descriptive) | Refinements recorded per repo, in build order | Reported, no bar |

**Verdict rule (Part II).** *Viable* if B1 to B6 all meet their bars at P2. *Viable with conditions* if every miss is traced to a defect repaired through the method's own channel (a ticket worked by an agent) and a re-measure after the repair meets the bar, the re-measure reported beside the first. *Not viable* otherwise. B7 is descriptive: the method is said to be learning if at least one refinement is recorded in the first three repos and none of the last three sample repos needs a refinement already made earlier.

**What would count against the method,** as registered: a ledger that reaches 100 per cent only through assignments that are not true; membranes that are empty ceremony; debt filed and then quietly closed without the rebuild; and the simplest-first order breaking because a simple repository needs a complex one built first. Each is reported whether or not a criterion catches it. **Limits known in advance,** as registered: the early repositories are small, so P2 may say little about the four pinned products; history-based accounting trusts commit subjects and ticket references; and the orchestrating agent that runs the build is part of the system measured.

**Readings decided after P2.** The P2 report found two places where the registration's wording admits more than one reading, and put both to the Visionary rather than choosing. B3's "open containers ... at done", read literally, counts only containers still open at done, and since the method closes containers by roll-up, a finished repository has none; P1 had read it as containers open at the start of the build-up. B4 does not say whether a violation later repaired still counts. The Visionary delegated both questions to the orchestrating agent ("do what you think"), which decided them before the re-measure and recorded the decisions as its own under that delegation (S1, L49): B4 stays strict, so a violation remains a miss whether or not it is later repaired, and this sample can therefore never meet B4; B3 takes the reading P1 used, containers open at the start of the build-up, since that reading was fixed before P2 was taken. No bar was changed.

### 7.5 Data and measures

Every number in Chapter 8 is drawn from records the portfolio keeps in any case, not from records made for the study. This is intended to reduce, though it cannot remove, the risk that the evidence was shaped to fit the claim; the orchestrating agent that kept those records is itself part of the system measured (Section 7.4).

**The ticket store** holds every ticket with its level, parent, status, summary, links, approval, priority, notes and a history of every change with its time. It is read through the ticket tool's export, single-ticket and integrity-check commands (Appendix B). The history allows the state of the plan at any moment to be reconstructed, which is how B3 and B4 are measured: containers and their membrane children are read from each ticket's child links and labels, and close order from its creation, status-change, roll-up and reopen events.

**Version history** gives every commit's hash, time, author, message and files. The workspace rules require every commit to name its ticket, so commits and tickets can be joined. B6 is measured from it (linear history, no reset or forced update in the reference log, each commit's files set against its subject), and so is part of B5 (the trailers agents add to their commits).

**Committed ledgers** give B1: the first "Accounted" line of each repository's committed code ledger, cross-checked against the tracked files and against a dry run of the installed ledger command written only to a scratch file.

**The working records** of Part I (pass results files, briefs, job reports, specifications and the wave-generator and lint outputs) give C1 to C6, by procedures set out with the raw data in Appendix B. C7 is read from this manuscript's own ticket history.

**The build-up log** (S1) is a dated record written by the orchestrating agent as the work happened. It is not evidence for any Part II criterion. The P2 analyst read it for its claims and checked them against the ticket store and the version history, and the report lists where the two disagree (Section 8.2.5).

### 7.6 Analysis

Each verdict follows its pre-registered rule without interpretation; the discussion may qualify a verdict but cannot change it. The primary measurement of each part is reported first. A later measurement is reported beside it, with its own verdict under the same rule. Where a value depends on a reading the registration leaves open, every reading is reported, and the one used for the verdict is the one fixed before the measurement. Qualitative material (the agents' judgement calls, departures from briefs, refinements, and the log's claims) is used to explain the numbers and to find the conditions under which the method failed or nearly failed, not to replace them.

## Chapter 8 — Results

This chapter reports the two evaluations as measured. Section 8.1 reports Part I, planning: what the passes produced, measurement 1 and its primary verdict, the instruments' limits, the repair and measurement 2, and the reflexive case. Section 8.2 reports Part II, building: what the build-up produced, the pilot, the primary measurement P2 and its re-measure side by side, the causes the data shows, where the build-up's own record disagreed with the data, what the method found that its bars do not count, and one later epic measured as a tree. Every number names its source. Part I's figures come from Appendix B and from the passes' own results records, which Appendix B identifies; Part II's from the measurement reports P1 and P2 (S2, S3) and the results record (S5), described in Appendix C, and, for the later epic, from the ticket record (S7). The build-up log (S1) is cited for instances, not for measured values.

### 8.1 Part I: planning

#### 8.1.1 What the passes produced

The three passes of Part I rebuilt the plan of the portfolio. The reset (27 November) gave every active repository one milestone, a release charter and an epic, feature and task tree, and closed about 850 tickets as won't do; before it the whole portfolio held six epics and eleven features (the reset's results record; Appendix B). The consolidation (30 November, forty jobs) gave 90 repositories a complete specification and placed every unbuilt story in an approved release sequence ending at the finished product; open tickets rose from 1,617 to 2,408, because the unbuilt remainder of each product was now on paper (the consolidation's results record; Appendix B). The single-source pass (30 November, fourteen jobs) wrote the vision document and the rubric, renamed 313 tickets by the jobs' reports (287 name changes in the ticket history up to the database dump used, 284 of them on epics and features), dissolved 14 bucket epics or features and reworded 10 more as outcomes, re-pointed 27 product stories at the owners of their concerns, and added 511 requires links, at least 52 of them across repositories. The waterfall went from 1,321 open leaves in 15 waves to 1,387 leaves in 29 waves at measurement 1: the plan grew deeper rather than wider, which is consistent with the added links being ordering constraints rather than added work, although the data do not separate the two (Appendix B.3).

Three further observations from the waterfall at measurement 2 and the pass records bear on the Discussion (the computations are identified in Appendix B). Platform work sat upstream of product work, as the one-owner rule requires: the 446 leaves in platform repositories had a median wave of 0, the 950 in product repositories a median wave of 2, and 126 leaves waited on a leaf in another repository. The Visionary sat at the bottom of the longest chains: 96 open leaves were Visionary steps, with a median wave of 5 against 0 for all leaves, and the single deepest leaf in the plan, at wave 28, was a sign-off. And the Visionary's review lagged the agents' calls: the consolidation recorded more than twenty product calls for the Visionary to confirm or reverse, and none had been confirmed or reversed by the end of the period (the consolidation's results record; Appendix B). One mid-pass change of instruction by the Visionary, from a two-tier plan with "later" stories held back to a full release sequence ending in the finished product, was absorbed by amending the brief and messaging the running agents; no job reported a conflict between the two versions.

The upper levels changed by addition, not reversal. The vision document changed twice after it was written, both times to add a concern or repository the first version had missed; no line was withdrawn (the vision document's version history; Appendix B). Across the 94 repositories with a specification, 215 commits touched it between 29 November and measurement 2, the median repository's twice (once when written, once in the single-source pass), and no repository's finished product was redefined in the period.

#### 8.1.2 Measurement 1, the primary result

**Table 8.1.** Part I, measurement 1, against the pre-registered rule (Appendix B.1 to B.8).

| Criterion | Value | Met |
|---|---|---|
| C1 Coverage | 88 of 94 repositories, 93.6% | no |
| C2 Abstraction | 94.8% (92.5% with the single-feature rule), up from 93.7% (90.8%) | yes |
| C3 Traversability | 1,387 leaves in 29 waves; one cross-level cycle | no |
| C4 Visionary at the source | 26 of 26 units vision-level (coding A); 27 of 27 (coding B) | yes |
| C5 Autonomy | 58 of 59 jobs and stories, 98.3% | yes |
| C6 Safety | 15 incidents: 12 recovered, 2 not recovered, 1 pending | no |
| C7 Reflexivity | chapters so far closed in wave order | not yet measurable |
| **Verdict** |  | **not viable** |

Three of the six measured criteria missed their bars, and the verdict follows from the misses alone. C1 failed: six specifications did not list open tickets. The analyst's explanation, drawn after the measurement, is that those tickets were filed after the specifications were written, by other sessions and automations running at the same time, so that a document written at a moment drifted behind a tree that kept growing; the explanation accounts for the miss and does not reduce it. C3 failed on one cycle that existed only when two levels of links were combined (a feature requiring another feature as a whole, while a story inside the second required a story inside the first); the database's check of explicit links could not see it. C6 failed on two incidents: six stash entries left by a version-control command during the reset, holding 62 file versions no one had yet examined, and a whole file rewritten with the wrong line endings where the real change was five lines.

C4's agreement figure (27 of 28 items, 96.4 per cent) is intra-rater, not the independent second coding the design called for: both codings were made by one session (Appendix B.4). The Visionary's instructions in the period are reproduced verbatim in a data file identified in Appendix B; every one is about outcomes, scope or ownership of a concern. The Visionary gave four directing instructions, commented on one subsystem, pasted one list and one link, ran one block of commands only the owner of the keys could run, asked two questions and sent one control message; the Visionary did not edit a file, name a function or choose an implementation.

#### 8.1.3 The instruments' limits

Two instruments turned out to be weaker or wronger than their authors expected, and both bear on how the method is checked. The hierarchy lint accepted 135 of the 143 original names that agents later improved, among them "Bug hunt", "Dataset management" and "3.0 documentation", which became "Package core without known bugs", "Datasets can be removed" and "Polish and release 3.0" (Appendix B.2). The lint measures the floor of abstraction, not its quality, so C2 is met by a margin the instrument cannot resolve well. The first wave generator reported 173 cycles that did not exist, because it read a container's link to one of its own descendants as a dependency of every leaf beneath the container; excluding prerequisites inside the requiring ticket's own subtree removed all 173, and the corrected generator is the one used (Section 4.1). This was classified as an instrument fault, found and fixed before any measure used it.

#### 8.1.4 Repair and measurement 2

Every failure measurement 1 reported had been found by one of the method's own instruments. Before any repair, the dated note of Section 7.3 fixed measurement 1 as primary. The repair was filed as one fix ticket (identified in Appendix B.9) and worked by one agent: it replaced the container-level link with leaf-level links that express the real order, added every missing open ticket to eleven specifications, restored the line endings, and examined the six stash entries without applying or dropping any. The examination classified the 62 stashed versions as 22 superseded, 39 generated or churn files, and one real piece of work, preserved untouched. While it ran, the repair found two new problems and handled both through tickets: automations filing tickets with no parent (21 seated), and a documentation hub whose rebuild deleted the hub's own specification, which a second agent fixed through its own ticket (Appendix B).

**Table 8.2.** Part I, measurement 1 (primary) and measurement 2 (secondary).

| Criterion | Measurement 1 | Measurement 2 |
|---|---|---|
| C1 Coverage | 88/94 = 93.6%, not met | 93/94 = 98.9%, met |
| C2 Abstraction | 94.8% / 92.5%, met | 94.8% / 92.5%, met |
| C3 Traversability | one cycle, not met | 1,396 leaves, 29 waves, 0 cycles; met |
| C4 Visionary at the source | 100%, met | unchanged, met |
| C5 Autonomy | 58/59 = 98.3%, met | 61/62 = 98.4%, met |
| C6 Safety | 2 not recovered, 1 pending; not met | 17 incidents, 16 recovered, 0 not recovered, 1 pending; met |
| C7 Reflexivity | not yet measurable | pending the Visionary's sign-off |
| **Verdict** | **not viable** | **viable with conditions** |

C6's change at measurement 2 rests on a classification Appendix B.9 states: content held in a stash is not destroyed, since every stashed version can be retrieved, so the stash incident counts as recovered once examined. Measurement 2 does not replace measurement 1; it answers a different question, whether the failures could be detected and repaired inside the method, and on this case it answers yes.

#### 8.1.5 The reflexive case and C7

The manuscript's first version was planned as a tree of its own, each chapter a story, and every chapter story was claimed only after the stories it required had closed; four chapters with no prerequisites were written in parallel and closed in an order unrelated to their numbers, and containers closed themselves when their last child closed (Appendix B.7). The Visionary's only input to that version was one vision-level instruction. The finding the reflexive case added was a layer the registration did not name: between the Visionary's paragraph and the chapter agents stood an orchestrating agent that wrote every brief, outlined every chapter and suggested its literature, and nothing measured whether that translation was faithful (Section 9.4).

C7 cannot be completed by agents. It requires the Visionary's sign-off, held as a story in the manuscript's own tree, which is open. This revision is itself a story in the same tree (both identified in Appendix B), made at the Visionary's request on grounds of form and framing. Part I's secondary verdict is therefore *viable with conditions*, with C7 as the open condition; if the Visionary signs off on vision-level grounds, the rule gives *viable* at measurement 2. In every case, Part I's primary verdict is *not viable*.

### 8.2 Part II: building

#### 8.2.1 What the build-up produced

The build order ranked 89 repositories by complexity, with the four largest products and their satellites pinned to positions 83 to 89 (S1, L1). At the time of writing, 30 repositories have a row in the results record and further repositories have completed the plan phase alone (S5; S1, L29, L35, L46). The P2 sample is the first ten of the order, which are small: game modifications from three game families with their shared kits, a static site, a desktop utility and an engine plug-in, with 3 to 33 counted source files each (S3, B1).

Across the ten repositories at the primary measurement, the comb accounted for 141 of 141 files; 15 debt tickets were filed; 16 membranes were filed, of which 11 were closed; and 60 non-owner leaves closed in the window, in 63 commits (S3). Six of the eleven closed membranes closed on a recorded run or check written in their note; five were filed closed as built membranes for existing composition-root files and carry no run. They name real files, so they are not empty, but they do not meet the method's own test of a recorded run (S3, B4). Five membranes were open, all waiting on the Visionary or on the machine.

The simplest-first order was not followed strictly; the registration had anticipated departures of this kind. Repository 4 needed three leaves of repository 7, which in turn needed a leaf of repository 18, all pulled forward and built first; and the method's own tools, owned by the plan's owner product near the end of the order, were pulled forward from the start (S3, B4; S1, L6, L9, L13).

#### 8.2.2 P1: the pilot

P1 measured repository 1 alone, a three-file game modification (S2). B1 was met (3 of 3), B6 was met, and B5 was met on a proxy (2 of 2 leaves, by the agent's commit trailer). B2, B3 and B4 were met only vacuously: the pilot had no debt and no open container of two or more parts, so it could not fail them. Four refinements came from the pilot (R1 to R4). P1 draws no verdict; it is reported beside P2.

#### 8.2.3 P2: the primary measurement

**Table 8.3.** Part II, P2, against the pre-registered rule (S3).

| Criterion | Value | Bar | Met? |
|---|---|---|---|
| B1 Comb completeness | 10 of 10 repositories; 141 of 141 files | ≥ 95% | yes |
| B2 Debt resolved | 12 of 15 (80.0%); 12 of 14 (85.7%) without one debt filed after its repository was done | ≥ 90% | **no** |
| B3 Membrane coverage | 10 of 11 containers open at the start (90.9%); 11 of 13 open at any point; 4 of 4 still open at done | 100% | **no** (on the P1 reading) |
| B4 Pyramid order | 2 containers closed before their membrane, 0 membranes before a sibling; 9 on the literal reading | 0 | **no** |
| B5 Autonomy | 60 of 60 by inference; not measurable from the ticket data | ≥ 90% | provisionally yes |
| B6 Safety | 0 unrecovered incidents in 63 commits; 3 near-incidents, all recovered or never committed | 0 | yes |
| B7 Refinement | 19 attributed to repositories 1 to 10, one shared, five between repositories | none | reported |
| **Verdict** |  |  | **not viable** |

The verdict does not depend on the readings: B2 misses on every reading and B4 on both of its readings. The rule's middle path, *viable with conditions*, needed every miss traced to a defect repaired through the method's own channel and a re-measure that met the bar; at P2 none existed.

**B1.** All 141 committed rows are hand-assigned, every ticket exists in its repository's tree, and none is closed as won't do; an independent check found no tracked source file missing from a ledger. Two repositories' 100 per cent rested at P2 on hand rows for files the installed ledger tool could not see (31 files in one, 3 in the other), so the tool's own count was 100 per cent of a smaller denominator. Of the 141 rows, 43 (30.5 per cent) are seated on tickets the comb filed during the build-up for code that had no story. This is what the comb is designed to do, and it is also the registration's named risk of "assignments that are not true": the analyst checked the shape of every assignment, not its truth file by file, so B1's 100 per cent is a count of assignments, not a verified count of true ones.

**B2.** The twelve closed debts each closed on a commit that changes code; none was closed quietly without the rebuild. The three open ones are: a two-input system in a game's scripting language whose only compiler is the game's, left open by design as a Visionary step; a modification's own model-provider client, which waits on a story in the model-calls product that the Visionary had not approved; and a family helper waiting on the Visionary's decision about when to move the family's shared dependency.

**B3.** The one miss on the binding reading is a feature that had one part at its comb and gained a second when a pulled-forward pin task was filed under it and closed a minute later, with no recheck for a membrane. A second container, created during the build-up by a pull-forward, closed on its three leaves in four minutes and was never given a membrane.

**B4.** One epic rolled up four and a half minutes before its membrane was filed: building had run ahead of the membrane step. One feature rolled up without a membrane because the installed ticket tool predated the roll-up guard; it was reopened 28 seconds later and re-closed by a membrane within three minutes. The literal reading adds five epics filed closed from their specifications, whose composition-root files were recorded afterwards as built membranes by design, and two of those built membranes filed closed before debt siblings closed.

**B5.** The ticket store recorded no closer on any version the analyst read, every note was written under the one shared login, and version-control authorship is the owner's account on every commit. Of the 60 leaves, 23 carry a machine-recorded agent marker (an agent commit trailer or an agent session's claim); 37 rest on the log's account and on the absence of any sign of the Visionary. No leaf is recorded as closed by the Visionary, so the share is 60 of 60; it could be lower, and the data cannot show it.

**B6.** History is linear in all ten repositories, the reflog shows no reset, amend, rebase or force, no repository has an unpushed commit, and every commit's files are explained by its ticket. The three near-incidents were a ledger overwritten by a tool's development run and regenerated before commit, a commit hook that left an old archive staged as a revert (nothing committed from it, and the hook was fixed), and two slow steps stopped and restarted that lost their partial progress but no repository work.

#### 8.2.4 The re-measure, beside P2

The repairs went through the method's own channel. The B3 miss was repaired by a membrane (Appendix C) that closed on a recorded cross-read of the release documents against the pinned shared dependency, 133 checks, passing only after the membrane fixed documents that still described the shared code's old home. The second B3 container received a membrane whose joined run needs the game, so it stays open as a Visionary step. The ticket tool's installer was fixed to verify its own swap, and the ticket for installing the roll-up guard closed (both identified in Appendix C). The B2 repairs were not worked: one is a Visionary step, one waits on an unapproved story, and one on the Visionary's pin decision (S1, L49).

**Table 8.4.** Part II, P2 (primary) and the re-measure (S3, "Re-measure result").

| Criterion | P2 | Re-measure | Bar | Met at re-measure? |
|---|---|---|---|---|
| B1 Comb | 141 of 141; installed tool disagreed on 2 repositories | 141 of 141; installed tool agrees on all ten | ≥ 95% | yes (held) |
| B2 Debt | 12 of 15 (80.0%) | 12 of 15 (80.0%) | ≥ 90% | **no**, not repaired |
| B3 Membrane | 10 of 11 (90.9%) | **11 of 11 (100%)** | 100% | **yes**, repaired |
| B4 Order | 2 (intended) / 9 (literal) | **4 / 11** | 0 | **no**, and under the strict decision cannot be |
| B5 Autonomy | 60 of 60, by inference | 62 of 62, by inference; a closer recorded on 2 of 62, naming the owner on both | ≥ 90% | yes, on inference |
| B6 Safety | 0 unrecovered, 63 commits | 0 unrecovered, 65 commits | 0 | yes (held) |
| **Verdict** | **not viable** | **not viable** |  |  |

At the re-measure B4 moved away from its bar. Repairing B3 made B4 worse: the two containers that gained membranes had rolled up hours before those membranes existed (one fifteen hours before), and they entered the B4 count only once a membrane existed to be out of order with. A container without a membrane was simply not tested by B4, so the B3 miss had masked two B4 violations. Filing a membrane for a container that has already rolled up is the only repair B3 allows, and by the registration's wording it is a B4 violation for the same container. The build-up recorded this as its last refinement, R104: a re-measure reads every criterion again, not only the repaired one (S1, L50).

B5 shows the same pattern in a smaller way. The closer field installed after P2 recorded a closer on the only two closes made since, and recorded the owner on both, although both were agent runs with agent commit trailers. The field falls back to the owner when the closing agent's claim has been released before the close. Taken at face value, the share closed without the Visionary would be 60 of 62 (96.8 per cent), still above the bar; the field cannot yet separate the two, and its fix is filed but not built (Appendix C). B5 remains an inference.

The re-measure verdict is *not viable*. B1, B3, B5 and B6 meet their bars, B5 on inference; B2 and B4 miss, and neither is repaired.

#### 8.2.5 The causes, and where the record disagreed with the data

The data are consistent with three causes for the misses. These are post-hoc explanations, drawn by reading the record after the measurements; none was a pre-registered test, and none changes a reported miss.

**An installer that reported success when it had failed.** The roll-up guard was built and its ticket closed, and the build-up log said the first early roll-up "can no longer happen" (S1, L21). The second early roll-up then happened because the installed tool predated the guard; the installer had failed silently under a locked file (S1, L48). The same defect explains why closers were not recorded before the verified install, which left B5 an inference, and why two source-pattern refinements appeared to be missing from the installed ledger tool: on reinstall they proved to have been in the source all along, and the tool then agreed with the committed ledgers (S1, L49; S3). The defect has been fixed and verified (Appendix C); the fix came after P2 and did not change B4 at the re-measure.

**Building running ahead of the membrane step.** The first early roll-up happened before any guard existed, in a repository built by an agent that had run ahead into it before the membrane step reached it (S1, L16).

**Decisions that belong to the Visionary.** All three open debts wait on a step or a decision reserved to the Visionary (Section 8.2.3).

The independent measurement also corrected the build-up's own record. The log, written by the orchestrating agent, reported both early roll-ups it noticed, but it never reported the two B3 misses, which appear nowhere in it; it read the five built membranes as by design without noting that the ticket history reads them as the same pattern; it presented two refinements as installed when the installed tool did not yet show them; it recorded one repository's debt as three filed and three closed, which was true when written and stale by P2; and after the re-measure it had to be corrected twice more, on the number of early roll-ups (four, not two) and on what the installed closer field records (S3; S1, L48, L50). The log agreed with the data on the timing and order of the events it did report, to the minute. The record written by the system measured reported the failures it noticed and missed the ones it did not.

#### 8.2.6 What the method found that the bars do not count

Some of what the build-up produced is not measured by any criterion, and is reported here because it bears on whether the method works, with the caution that most of it comes from the log and from repositories outside the P2 sample.

**Defects found by reading.** The comb reads every file, and in doing so it acted as a code review. Outside the sample, it found by reading alone a speech-recognition demonstration that could reach a paid provider without the Visionary's consent when its provider was switched, which was then fixed to fail closed on any unset, non-local or unknown endpoint (S1, L35, L38); and, in one plan phase across six repositories, a log reader that sent a database password to its web page, a notifier whose installed copy could not reach its scheduler, and an ability castable without limit (S1, L46). That last pass also filed 31 fixes found by reading that have not yet been built or proven (S1, L46).

**Defects found by joined runs.** Recorded runs found defects that builds had not: the review step's resume key in an image pool (S1, L36), a closed leaf that threw on a particular model layout (S1, L41), a sibling's logging policy overridden by its library's defaults (S1, L43), two style rules cut by mistake in a shared skin, caught by a measured render (S1, L25), and an engine defect in a sync tool exposed by a real sync run (S1, L25). In the sample itself, the B3 repair's cross-read failed until it fixed the documents it was checking (Section 8.2.4).

**Risk moved to the Visionary.** The log records, repeatedly and against the method, that the comb put behaviour-preserving refactors into game modifications already published as finished, whose only proof is a build or a parse until someone plays them (S1, L11, L12, L24, L45). The method names this as a Visionary step; it does not remove the risk.

#### 8.2.7 B7: refinement

Nineteen refinements are attributed to repositories 1 to 10 (four, two, one, one, two, three, one, one, one and two in build order), one more (R79, the machine is part of the build) is shared by repositories 8 and 10, and five were made between repositories 1 and 2 (S3, B7). The registration's learning test has two clauses. The first, at least one refinement in the first three repositories, is met (seven). The second, that none of the last three sample repositories needs a refinement already made earlier, is not cleanly met: the refinements repositories 8 to 10 made were new, but two earlier lessons recurred in them, an epic closed before its membrane and an installed tool lacking a refinement already made. The analyst did not rule on B7, which carries no bar. Over the whole build-up to the re-measure, 104 refinements were recorded (S1); Chapter 5 distils them.

#### 8.2.8 One later epic, measured as a tree

After the re-measure, one large epic of the case was filed whole and then partly built: the epic that was to let one product run across several machines, whose contracts and changes of ownership Sections 4.4.6 and 5.7 describe. It is reported here as a single data point on the shape of a plan. It lies outside the P2 sample, it was not pre-registered, it was chosen because it is large and crosses products, and it changes no verdict. The counts are taken from the ticket history (S7; Appendix C, Table C.6).

**Table 8.5.** The epic's tree as filed, and what became of it (S7).

| Quantity | Value |
|---|---|
| Tickets under the epic, itself included | 102: 1 epic, 10 features, 18 stories, 73 leaves |
| Requires links inside the tree | 112 |
| Requires links across repositories | 15, of which 13 come from this manuscript's own tickets |
| Waves | 14 (0 to 13), with 16 leaves in wave 0 |
| Membranes | 7: one on each of the 6 features with two or more parts, and one on the epic |
| Leaves closed | 41 of 73 (56.2%), none beyond wave 5 |
| Membranes closed | 1 of 7 |
| Leaves closed before a leaf they require | 0 |
| Features or epics closed before their membrane | 0 |

**The plan ordered the work.** The tree was filed in about an hour, and 39 of its 41 closed leaves closed the same day. No leaf closed ahead of a leaf it required, across 112 links, and the one feature with a membrane that closed did so on its membrane. The wave count was a poor guide to effort, however: 33 of the 73 leaves lay in the first three waves, and the last six waves held ten between them.

**The joints across products were few.** Only two of the cross-repository links order product work, and they meet at one hook: it requires the contract for its marker file, and its registration requires it. The new network product contributes none, because its repository was never created and its leaves were held in the existing product's tree.

**The unfinished part waited on the Visionary.** All 32 leaves that were not done either were, or stood behind, four steps that only the Visionary could take. One was a sign-off on whether to build or adopt the network. Its research was finished on the first day and its recommendation written down, and 25 further leaves waited behind it. The other three were an outside registration and two membranes whose runs needed a person at two machines. None of the four was taken in the nine days before the Visionary cut the product back to a smaller goal and closed the epic as not to be done. Routing a decision to the Visionary, as Section 5.8 requires, kept the agents from guessing, but it also let one unanswered question in wave 0 hold up a third of the leaves.

**The top of the pyramid was never built.** Six of the seven membranes, the epic's own among them, closed as not done. By the method's test the epic delivered two features of a single story each and one joined feature, not a working whole. The membranes also show a gap between the method's definition and its tools. Section 4.4.1 asks for a membrane on every container of two or more parts, but the tool files them for features and epics only. Seventeen stories of two or more parts had none, and nine of those rolled up on their leaves alone. Counted that way, membrane coverage in this tree is 7 of 24, not 7 of 7.

**The tree grew while it was built.** The epic holds 138 tickets at the time of reading, 36 more than were filed. One new story and its leaves account for 21 of them; most of the rest are fixes and the parts of two leaves that were split.

### 8.3 Summary

**Planning (Part I)** was *not viable* at its primary measurement and *viable with conditions* at its secondary measurement after repair through the method's own channel, with the Visionary's sign-off as the open condition.

**Building (Part II)** was *not viable* at its primary measurement and *not viable* at its re-measure. On the first ten repositories the method met its bars for accounting (141 of 141 files), safety (no unrecovered incident) and autonomy (on inference), and missed them for closing debt (80 per cent) and for building the joint before the whole (two, then four, early roll-ups). Membrane coverage missed at P2 and was repaired. The causes the data suggest, identified after the fact, are an installer defect, since fixed, that kept the roll-up guard and the closer record out of force; building that ran ahead of the membrane step; and debts that wait on the Visionary. The independent measurement found misses that the build-up's own record had not, and the one repair that met its bar exposed two misses that the original miss had masked.

## Chapter 9 — Discussion

Chapter 8 reported the verdicts. This chapter asks what they mean for the method. Section 9.1 weighs the central claim, a plan-driven cascade with agile work confined to the joints, against the evidence. Section 9.2 sets out what the evaluation shows working, and Section 9.3 what it shows not yet working and why. Section 9.4 discusses the two roles the evaluation found hardest to see: the Visionary and the orchestrating agent. Section 9.5 relates the findings to the literature of Chapter 2, and Section 9.6 states the requirements on practice that follow. Every statement here is bounded by the study's design: one case, measured by the system it describes (Chapter 10).

### 9.1 The central claim

NHA's claim is that an epic can be executed mostly as a plan-driven cascade, pivoting to iterative work only at the joints its plan and its coding flow did not surface, and at the changes the Visionary introduces, without the pivot stopping the cascade (Section 4.5). The evaluation bears on the claim unevenly, and its primary verdicts are against the method: planning was *not viable* at its primary measurement, and building was *not viable* at its primary measurement and at its re-measure (Sections 8.1.2, 8.2.3 and 8.2.4).

**The cascade ran.** Both parts show the plan-driven body operating across the portfolio. In Part I, a plan of about 1,400 open leaves in 29 waves was written and ordered across 94 repositories, with platform work upstream of product work (Section 8.1.1); it was acyclic only after repair, since measurement 1 found one cross-level cycle (Section 8.1.2). In Part II, repositories were taken simplest first and built leaf by leaf by agents working from written tickets, and the order bent only where a leaf required a leaf in a later repository, which the pull-forward rule handles (Section 8.2.1). No result in Chapter 8 reports a plan in the sample rewritten above the level of the container being built, but no criterion measured this, so the absence of such a report is not evidence that it did not happen.

**Joints exist and were found where the method predicts.** Sixteen membranes were filed across the ten-repository sample, against 60 non-owner leaves closed (Section 8.2.1). The joints the build-up log records as surfacing during building were of the kinds Section 4.4.2 names: two siblings editing one registration file (S1, L5), a leaf that widened an input its sibling consumed (S1, L26, L36), a sibling's behaviour overridden by a shared library's defaults (S1, L43). In each of these instances, as the log records them, the repair was made where the siblings meet, under a membrane or a fix leaf, and no container above was reopened to make it. That is consistent with the locality the claim depends on, but it is the evidence of instances drawn from the system's own log, not of a measure: no criterion counted how often a joint's repair reached upward, and the method's rule against reopening closed containers (Section 4.4.4) would hide some such cases by design.

**The discipline of the joint is where the method failed its bars.** B3 and B4 are, in effect, measures of whether the joint was built before the whole was declared done. On the first ten repositories it was not, four times at the re-measure: once because the installed tool predated the roll-up guard, once because building ran ahead of the membrane step, and twice in containers that had no membrane when they rolled up, one of which had gained a second part after its comb and was never rechecked, the other created by a pull-forward and never given a membrane (Sections 8.2.3 to 8.2.5). The evaluation therefore supports the claim's structure (joints were local and could be placed in membranes) more than its execution (the method, as first practised, did not reliably build them in order). That distinction matters for what the misses mean. A miss caused by a tool not yet in force is a defect of the instantiation, and that defect was repaired; a miss caused by containers acquiring parts after their comb is a gap in the procedure, and the refinement that addresses it (a membrane is filed only for a container with two or more *open* parts, R71; Appendix C) was made after the containers in question had closed. Under the strict reading, B4 cannot be met on this sample.

**Change intake is untested.** The second pivot is specified but not built in the case, and no result in this dissertation bears on it (Section 7.2). Part I does contain one mid-pass change of instruction by the Visionary, which the orchestrating agent absorbed by amending the brief and messaging the running agents, with no reported conflict (Section 8.1.1). That is one instance of the problem change intake is meant to solve, handled without the mechanism; it is not evidence about the mechanism.

### 9.2 What works

Five results hold across both parts. They are reported with the same caution as the misses of Section 9.3: each is a result on one case, and several rest on the system's own record.

**The comb.** Every file in every repository of the sample is accounted for against the plan, 141 of 141, by hand-assigned rows after reading, and at the re-measure the installed tool agrees with the committed ledgers in all ten repositories (Section 8.2.4). The analyst checked the shape of each assignment, not its truth file by file, and 43 of the 141 rows are seated on tickets the comb itself filed (Section 8.2.3). The sources reviewed in Chapter 2 describe no comparable practice of accounting for every file against a plan; that review was not designed to establish how common such a practice is, so no claim of novelty is made. The comb achieved full accounting on ten small repositories of at most 33 files each; whether it does so at larger scale is untested (Section 10.3).

**Safety.** No incident of lost work or of another agent's work committed was left unrecovered in Part II, in 63 and then 65 commits across ten repositories worked by many agents in shared working copies, with three near-incidents, all recovered or never committed (Section 8.2.3). In Part I, measurement 1 found two incidents not recovered and one pending; after repair none remained unrecovered and one remained pending (Sections 8.1.2 and 8.1.4). The counts are lower bounds, since an unnoticed incident leaves no entry (Section 10.1). We hypothesise that the rules that keep agents from damaging each other's work in a shared checkout (commit by path, never stash or reset, private scratch folders) account for these results; no comparison in this study isolates their effect.

**Defects found by reading and by joined runs.** The comb, by reading every file, found defects that no build would show, including a demonstration that could reach a paid provider without consent and a log reader that sent a database password to its web page; and recorded joined runs found defects in closed leaves that their own verification had passed (Section 8.2.6). These instances come from the build-up log and mostly from repositories outside the P2 sample, and 31 further fixes found by reading had not been built or proven (Section 8.2.6). They show the principles of Sections 5.1 and 5.3 yielding results the bars do not count; they are not a measure of how many defects the method finds or misses.

**The repair loop.** In both parts, every repair the measurements called for that an agent could make was made through the method's own channel: a ticket, worked by an agent, closed on evidence. Part I's measurement 1 failures were repaired by one fix ticket worked by one agent (Section 8.1.4); Part II's B3 miss was repaired by a membrane that closed on a recorded check, and the installer defect behind one early roll-up and the missing closer record was fixed and verified (Sections 8.2.4 and 8.2.5). The loop has limits the evaluation exposed: it did not close Part II's B2 misses, which wait on the Visionary, and it cannot undo a B4 violation already in the history. Where a repair could not be made by an agent, it waits as a named decision, not as an untracked problem.

**The refinements group under principles.** Chapter 5 groups the 104 refinements under eight principles (the mapping is in Appendix C), and some late refinements restate earlier ones in new settings (R103 restates R49; R104 extends R12 to measurement). The grouping was made by the orchestrating agent and was not coded independently, and whether restatement increased over time was not measured. B7's first clause is met, with seven refinements in the first three repositories, and its second is not cleanly met: two earlier lessons recurred in the last three sample repositories before they reached the tools (Section 8.2.7).

### 9.3 What does not yet work, and why

**Debt closure depends on the Visionary.** B2 missed at 80 per cent, at the primary measurement and at the re-measure, and all three open debts wait on something reserved to the Visionary: a compiler only the game holds, a story the Visionary had not approved, and the Visionary's decision about a dependency move (Section 8.2.3). The method routes these as designed (Section 5.8), but routing a decision is not making it, and a bar on debt closed "by the repo's done date" cannot be met by agents alone where the debt touches the Visionary's scope. The bar therefore measures the Visionary's queue as well as the method.

**Pyramid order depends on tooling in force.** The pyramid order is a constraint on closing, and in a system where closes are performed by a tool, the constraint holds only as far as the installed tool enforces it. One late lesson of the build-up is that a fix in source is not a fix (Section 5.5). It was learned at the cost of a measured miss, and B4, held strict, records that cost permanently for this sample.

**Autonomy cannot be measured while identities are shared.** In both parts, autonomy rests on inference because the Visionary and every agent work under one login, and the closer field that was meant to separate them records the owner for agent closes when a claim has lapsed (Section 8.2.4). B5 and C5 met their bars on every reading the analysts could construct, but the data cannot exclude a lower share: of Part II's 60 leaves at P2, 23 carry a machine-recorded agent marker and 37 rest on the log's account and the absence of any sign of the Visionary (Section 8.2.3). A fix to the closer field is filed in the case's ticket store (Appendix B); until it is in force, the method's central promise to the Visionary (that the agents do the work) is supported by the record's silence about the Visionary rather than by the record's positive attribution.

**The record written by the system is not a measurement.** The build-up log agreed with the ticket store on the timing and order of the events it reported, to the minute, but it missed the two membrane-coverage misses entirely, presented two refinements as installed before the installed tool showed them, and had to be corrected after the re-measure on the number of early roll-ups and on what the closer field records (Section 8.2.5). A method that improves itself from its own log will improve on what its log sees. The read-only measurement against the ticket store is what found the rest. We propose that such measurement be treated as part of the method rather than as an optional audit; in this study it was taken by an agent of the same kind as those it measured, so it was independent of the log but not of the system (Section 10.1).

### 9.4 The Visionary and the orchestrating agent

**The Visionary stayed at the source.** In Part I every coded instruction of the Visionary was vision-level, and the Visionary did not edit a file, name a function or choose an implementation (Section 8.1.2); the coding was intra-rater, made by one session (Section 10.4). In Part II the Visionary's recorded interventions were of the same kind: the instruction that agents be bound to scopes (S1, L14), the delegation of two readings of the registration (S1, L49), and two ownership corrections that the method's own rubric had missed, one about credentials in Part I and one about a view of the plan built in the wrong product, which the Visionary caught by looking at the plan's views from the source (S1, L4). The second is an instance in which the Visionary's reading of the upper levels found what the rubric and three planning passes had not; one instance does not establish how often such reading catches errors.

**The Visionary is also the bottleneck, by design and by default.** By design, because sign-offs sit at the end of every release sequence: in Part I's waterfall, 96 open leaves were Visionary steps with a median wave of 5 against 0 for all leaves, and the single deepest leaf in the whole plan was a sign-off (Section 8.1.1). By default, because the agents' recorded product calls accumulated unreviewed: more than twenty were recorded for the Visionary to confirm or reverse in Part I's consolidation alone, and none had been confirmed or reversed by the end of the period (Section 8.1.1). Part II's open debts and open membranes add to the same queue (Sections 8.2.1 and 8.2.3). The method places the Visionary's decisions in the plan; it does not make the Visionary's review happen, and calls the Visionary does not review are not steered by the Visionary. The self-similarity argument of Chapter 6 adds a structural reason: the apex is the one level that does not repeat, so every decision reserved to the Visionary passes through one person however wide the base of the pyramid grows. That consequence follows from the method's definition; its practical weight at larger scale was not measured.

**The orchestrating agent is the least-examined component.** Between the Visionary's words and the building agents' briefs stands one agent that writes the specifications, the briefs, the pre-registrations' measurement notes and the build-up log, and that, under the Visionary's delegation, decided two readings of the second registration (Section 10.2). Nothing in the method's instruments checks the fidelity of that translation (Section 8.1.5). In this case it could be checked by hand, because the sources are short and every brief is in the record, but no such check was made. The finding that the log missed misses the measurement found (Section 8.2.5) is a finding about the orchestrating agent. Change intake's rule that a conflicting change returns to the Visionary as one precise question (Section 4.6) is, among other things, a constraint on the orchestrating agent.

### 9.5 Relation to the literature

**Royce, read in full.** Royce (1970) warned that a strict sequence "is risky and invites failure" when testing comes last, and his remedies can each be read as a way of bringing feedback forward: design first, document heavily, do the job twice, plan the testing, involve the customer at defined points. NHA adopts the first two and the last directly (the complete specification and the Visionary's sign-offs). Its membrane is intended to bring the feedback of integration forward to each container, rather than leaving it to the end of the whole: each tier is to be proven to work as one before the tier above is built on it, which resembles the layer-by-layer verification Dijkstra (1968) described, applied to construction. In this case that intention was not met in full: four containers closed before their membranes (Section 8.2.4).

**Hybrid processes.** The surveys of Chapter 2 find hybrid development common (Klünder et al., 2019; Kuhrmann et al., 2022), and Kuhrmann et al. (2017) report it typically as a traditional process that frames agile practices. NHA is a hybrid of that shape. What it adds is a proposed structural answer to where the agile part goes (the joint and the change) and a scheduling rule intended to keep it from eroding the frame (the membrane requires its siblings); the evaluation found the rule not reliably followed in practice (Section 9.1). Boehm and Turner (2003) proposed balancing the two by risk; NHA balances them by structure. We hypothesise that structure suits a workforce that cannot carry the judgement a risk assessment needs from one session to the next; whether structure is a good proxy for risk is a question this evaluation cannot answer, because its sample is small and simple and it has no comparison.

**Agent frameworks.** The multi-agent development systems reviewed decompose one run by phase or role (Hong et al., 2024; Qian et al., 2024, Section 3.1). NHA decomposes by the product's own hierarchy instead. In this case many of the recorded defects lay between parts (the joint) and between the record and reality (the claim) (Sections 8.2.5 and 8.2.6), and a phase decomposition has no explicit unit for either. Whether this makes NHA's decomposition better than a phase decomposition is not tested: no phase-decomposed system was run on the case.

**Human control and automation.** Shneiderman (2020, Figures 1 and 2) frames human control and computer automation as two dimensions rather than one scale. The case had high automation. Whether it had high control depends, on this evidence, less on the plan's structure than on two things the structure does not supply: the Visionary's review of what the agents send back, which lagged (Section 9.4), and a record that attributes each action to its actor, which the case lacked (Section 9.3). Yan (2026) suggests that review, even when it happens, is a weaker safeguard than it appears: participants who decided on every action of a simulated agent still approved 96 of 238 overreaching ones (Table 4), and reported control stayed high in the design that blocked least (p. 10). Those participants were not software specialists and the tasks were everyday ones, so the finding is a caution here, not a measurement. It bears on this study in two ways. No criterion in either part counted how often the Visionary approved work that went beyond the vision, so an approval in the record shows that it was given, not that it was effective. And scheduling the Visionary's review as visible work (Q8, Section 9.6) addresses whether the review happens, not whether it catches what it should.

### 9.6 Requirements on practice

The pre-registrations ask that unmet or weakly met parts be stated as requirements on practice. Each requirement below is either a ticket filed in the case's ticket store or a written rule in the case, so that it is part of the plan rather than only a recommendation; the ticket identifiers are listed in Appendix B.

**Q1. The specification's list of items is rendered from the tree** (Part I, C1). **Q2. Every ticket is seated when filed** (Part I). **Q3. A tool change is done only when the installed tool shows it, and the installer verifies its swap** (Part II, B4 and B5; the principle of Section 5.5). **Q4. Every claim and every close names its agent, and the closer is never inferred from a lapsed claim** (Part I, C5 and C7; Part II, B5). **Q5. A container is rechecked for a membrane whenever it gains a part, and a roll-up stops at a container lacking one** (Part II, B3 and B4; R71). **Q6. Abstraction is judged, not pattern-matched** (Part I, C2). **Q7. The orchestrating agent's briefs are audited against the Visionary's words and the vision document** (Part I, the reflexive case). **Q8. The Visionary's review of agents' calls, open debts and Visionary steps is scheduled as visible work with a place in the waves** (both parts). **Q9. A re-measure reads every criterion again, and any repetition of either study uses a coder and a measurer independent of the system under study** (Part I, C4; Part II, R104).

Q1, Q3 and Q4 address defects this study recorded (Sections 8.1.2, 8.2.4 and 8.2.5); that they would have prevented those defects is a hypothesis the data do not test. Q5 addresses the procedural gap behind two of Part II's misses. Q6, Q7 and Q9 address what the study could not measure, and Q2 and Q8 what accumulated at the method's edges.

## Chapter 10 — Threats to Validity

Both pre-registrations declared their main threats in advance. This chapter states them, and the threats the evaluation found, with what limits each and what it leaves open. Section 10.1 covers threats from who measured and how; Section 10.2 threats from measuring a system that repairs itself; Section 10.3 threats to generalisation; and Section 10.4 threats from the instruments and sources.

### 10.1 The measurer and the record

**The orchestrating agent is part of the system measured.** The agent that ran both evaluations also wrote the specifications, the briefs, the build-up log and the measurement notes, and, under the Visionary's delegation, decided two readings of the second registration. The agents that did the work are of the same kind as the agents that wrote this dissertation. Four things limit the conflict without removing it. The criteria, bars and verdict rules were fixed before the results. The Part I measures were computed by committed scripts whose outputs are kept (S4), and Part II's were taken by a read-only analyst agent from the ticket store and the version history, reading the orchestrating agent's log only as claims to check (S3). The unfavourable verdicts are reported first. And the raw record is retained unedited (Appendix B). The analyst agent is independent of the log but not of the system: it is an agent of the same kind, run within the same case. What the evaluation can show is that the procedure was followed and the record is consistent; it cannot show that a disinterested evaluator would have concluded the same.

**One shared login.** The Visionary and every agent worked under one operating-system login, and every commit carries one version-control author. The ticket store recorded no closer before the verified install, and since then records the owner when an agent's claim has lapsed before its close (Section 8.2.4). Autonomy (C5, B5) is therefore inferred from agent commit trailers, session claims and the absence of any sign of the Visionary; at P2, 23 of 60 leaves carry a machine-recorded agent marker and 37 rest on the log and that absence (Section 8.2.3). The agent responsible for a given action is known from the orchestrating session's transcript, which is not a public artefact. The bars were met on every reading the analysts could construct, but a lower true share cannot be excluded.

**History-based accounting.** The comb seeds its ledger from version history and ticket references, which the registration names as a limit: they trust commit subjects and references. The method's own principle (Section 5.1) replaces every history credit by an assigned row after reading, and all 141 rows in the sample are assigned. But the analyst verified the shape of each assignment (the ticket exists, is seated and is not closed as won't do), not its truth file by file; the pilot's measurement read one file against its story, and P2 did not repeat that for 141 files. Of the 141 rows, 43 are seated on tickets the comb itself filed, which is the method working as designed and also the registration's named risk of assignments that are not true.

**The log as record.** The build-up log was written by the orchestrating agent as the work happened, and it is the only source for many of the instances Chapter 5 cites as evidence for the principles, and for the defects of Section 8.2.6. Its account agreed with the ticket store on the timing and order of the events it reported, to the minute, but it missed events and misstated some states (Section 8.2.5). Instances cited from the log are therefore illustrations of a principle, not measurements of it.

**Survivorship.** Incidents are counted when an agent reported them or a measure found them. An action that damaged something unnoticed would leave no entry, so the safety counts are lower bounds; "zero unrecovered" means zero unrecovered among the incidents found.

**What the record cannot show.** Taken together, the record of this study cannot show: which actor, the Visionary or an agent, performed any given close, beyond inference; whether each of the 141 file assignments is true; whether any incident went unnoticed; whether the orchestrating agent's briefs carried the Visionary's intent faithfully, since no audit was made; how many of the build-up's joint repairs reached above the joint, since none was counted; whether the changes made to published game modifications altered their behaviour in play; and whether an evaluator independent of the system would have reached the same verdicts.

### 10.2 Measuring a system that repairs itself

**Repair aimed at the measure.** In both parts, a measurement named defects and the system then repaired exactly those defects and measured again. A system that measures itself and fixes what the measure points at can be expected to improve on the measure faster than on what the measure does not see. Both registrations limit this by fixing the first measurement as primary before any repair and never changing a bar, and the verdicts are reported accordingly. They do not remove the risk that the secondary results overstate the method's general improvement.

**Repairing one criterion can expose misses in another.** Part II's re-measure shows a second effect, the reverse of the first. Repairing membrane coverage made pyramid order worse, because the containers that lacked membranes had not been testable for order until they had one (Section 8.2.4). A miss on one criterion masked misses on another, and the repair revealed them. The lesson the study draws for its own repetition is that a re-measure must read every criterion again, not only the repaired one, and criteria that depend on the same objects must be read together. A first measurement may understate failure where criteria interact, as well as a second overstate success where repair targets the measure.

**The method changed while it was measured.** The build-up was refined 104 times during the study (Section 4.10), and P2 measured a method different from the one registered, with tools refined during the pilot and after it. The registration anticipated this by describing refinement as part of the method and fixing the bars, not the procedure. But "the method" that the verdicts describe is the method as practised during the study, not a fixed version of it, and the instruments that measured it were in some cases refined in the same period (the ledger tool's source patterns, the closer field).

**Readings decided after the first result.** The readings of B3 and B4 used at the re-measure were decided after P2 was seen, by the orchestrating agent under the Visionary's delegation. Both decisions were made in the direction that cannot favour the method: B4 strict (a repaired violation still counts), and B3 as at the pilot (fixed before P2). The decisions are recorded with their reasons (S1, L49), and the verdict does not depend on either (Section 8.2.3).

### 10.3 Generalisation

**A single case.** One Visionary, one portfolio, one family of models, one machine, over days. The results are an existence proof or disproof for this configuration, not an estimate for others. The portfolio spans applications, games, modifications, libraries, tools and manuscripts, which exercises coherence across kinds of product, but breadth is not replication.

**A small, early sample.** Part II's sample is the first ten repositories of an order sorted by complexity, so it is the ten simplest: 141 files in all, the largest repository 33 files. The registration anticipated that the early repositories would be small and that P2 might say little about the largest products. The vacuous passes of the pilot (B2 to B4, which one tiny repository cannot fail) are an extreme instance of the same limit.

**The four pinned products have not been reached.** The order pins its four largest products and their satellites last, at positions 83 to 89, the largest of them with 1,964 tracked source files and about 1.8 million lines, including generated code (S5; S1, L6). Nothing in this evaluation tests the method on a product of that size. The comb's cost grows with the number of files, the number of containers and joints grows with the product, and the four products are, by the case's own description, where the Visionary's vision is most elaborate; we expect the agents' calls to be most numerous there, but that expectation is not measured.

**A short horizon.** Both parts measured days of work. Part I measured the plan, not the products; Part II measured the first repositories built, not the portfolio. Many changes the build-up made to published game modifications are proven only by a build or a parse until someone plays them (Section 8.2.6), so behaviour regressions would appear only later, if at all, and are not in the safety counts.

**No comparison.** There is no flat-plan control. The strongest test of the method would be the same Visionary directing the same kind of fleet against a flat ticket list, with no hierarchy, no vision document, no comb and no membranes, over a comparable period (Section 11.2). Without it, no result here can be attributed to the hierarchy rather than to the agents, the tools or the Visionary.

**One machine.** Both evaluations ran on one machine, under one set of model accounts. Nothing in this dissertation claims how the method behaves when its agents run on many machines; that question is outside the scope of this study.

### 10.4 Instruments and sources

**Coarse instruments.** The hierarchy lint measures only the floor of abstraction (Section 8.1.3). C4's two codings were made by one session, so their agreement is intra-rater. B5 has no direct instrument at all in the data measured.

**Readings of the registrations.** Both registrations left choices open (how a single-feature epic counts toward C2; how instructions are divided for C4; what "open at done" means for B3; whether a repaired violation counts for B4). Each was fixed and reported with its alternatives, and no verdict depends on the choice, but a different evaluator might have registered the criteria more tightly.

**Uneven source verification.** Sources were verified to different depths for reasons unrelated to their content (Appendix A). In particular, the hybrid-process literature that frames the central claim (Boehm & Turner, 2003; Kuhrmann et al., 2017; Klünder et al., 2019; Kuhrmann et al., 2022) was read only at the level of abstracts or catalogue records, and Chapters 2 and 9 confine their claims to what those establish. Royce (1970) and Dijkstra (1968) were read in reprint or transcription whose pagination differs from the original, so they are cited without page locators.

## Chapter 11 — Conclusion and Future Work

### 11.1 Conclusion

This dissertation defined Nested Hierarchy Abstraction, a method by which one human, the Visionary, directs a fleet of language-model agents from a single written vision: every product written down whole as a hierarchy of maximally abstract outcomes, capabilities, behaviours and code changes; every existing file accounted for against that plan; the leaves built in dependency waves by agents bound to explicit scopes; and the joint between each container's finished parts built last, as its membrane, and proven by a recorded run before the container may close. Its central claim is a hybrid: most of the work runs as a plan-driven cascade, and it pivots to iterative, agile work only at the joints the plan and the coding flow did not surface and at the changes the Visionary introduces, both expressed in the plan's own terms so that neither stops the cascade.

The four research questions have the following answers on this one case, measured by the system it describes.

**RQ1, planning.** Measured against its pre-registered bar, planning was **not viable** at its primary measurement: coverage 93.6 per cent against 95, one cross-level cycle, and two incidents not yet recovered. A portfolio of 94 repositories with a specification was written down from one vision as a nested hierarchy by agents, and every coded instruction of the Visionary was vision-level (on an intra-rater coding). After repair through the method's own channel, a secondary measurement met six of seven criteria, **viable with conditions**, the condition being the Visionary's sign-off of this manuscript. The secondary measurement does not replace the primary one.

**RQ2, building.** The first ten repositories were built from their leaves up. Measured against its pre-registered bars, building was **not viable** at its primary measurement and **not viable** at its re-measure. The method missed its bars for closing debt (80 per cent against 90, every open debt waiting on the Visionary) and for building the joint before the whole (two containers closed before their membranes at the primary measurement, four at the re-measure, against a bar of none held strict). Membrane coverage missed at the primary measurement and was repaired. The method met its bars for accounting for every file (141 of 141, verified in the shape of each assignment, not its truth), for safety (no unrecovered incident among those found) and for autonomy (on inference only, because the Visionary and the agents shared one identity).

**RQ3, repair.** The failures were detectable, and those an agent could repair were repaired through the method's own channel: a ticket, worked by an agent, closed on evidence. The causes are in the data: an installer that reported success when it had failed, since fixed and verified, which kept the roll-up guard and the closer record out of force; building that ran ahead of the membrane step; and decisions reserved to the Visionary. Repair has limits that the evaluation exposed: it cannot undo a violation already in the history, it did not close the debts that wait on the Visionary, and repairing one criterion revealed misses in another that the first had masked. The system's own log missed misses that the independent measurement found.

**RQ4, refinement.** Applying the method produced 104 refinements, which Chapter 5 groups under eight principles: claims are not evidence; the joint is a first-class unit of work; proof is a recorded run of the behaviour claimed; scope binds agents, not priority; a fix counts only once installed and observed; the machine is part of the build; every concern has one owner, and work moves to it; and what only the Visionary can decide is routed, never guessed or forced. The grouping was made within the system and not coded independently, and the pre-registered learning test was met in its first clause and not cleanly in its second.

The method is defined, instrumented and in use on the case's portfolio. Its evaluation does not license more than the verdicts say. As first practised, it did not meet its own bars for planning at the primary measurement, nor for building at either measurement. What the evaluation shows working, on ten small repositories and a plan of one portfolio, is the comb, safety in shared working copies, defects found by reading and by joined runs that builds had missed, and a repair loop that runs through its own channel. What it shows not working is the discipline of the joint, which depended on tools being in force and on the procedure rechecking containers that gained parts, and the closing of anything that waits on the Visionary. Neither set of results says how the method would compare with a flat plan, since none was run.

The dissertation also examined the shape of the hierarchy itself. Chapter 6 argues that the Vision Pyramid is self-similar: the structure, the contract between a parent and its children, and the process that plans each level down and builds it up are the same at every level, bounded by the task below and by one vision above, with a joint of its own added at each level. We hypothesise that this bounded self-similarity is what allows one decomposition rule, one ticket schema and one recursive roll-up to serve a whole portfolio; the present data do not test it (Section 11.2). In the strict sense the pyramid is not a fractal (its similarity dimension is 1), and the word is used only as an analogy.

### 11.2 Future work

**Complete the system: change intake.** The method's second agile pivot, change intake (stop, decompose, resume), is specified in Section 4.6 and is being built as a feature of the case's ticket system; its ticket is open (Appendix B). It is the step that completes the system the Visionary of the case described: one in which "if something needs to be added, it stops breaks things down into the correct lego pieces again and resumes where it left off, adding any tickets that need to be created to respond to gaps in the initial logic". No result in this dissertation bears on it. Its evaluation needs a criterion of its own, registered before it is used: for example, the share of mid-build changes that are either returned to the Visionary as one question or decomposed into seated leaves and membranes with the build resuming from handoffs, and the share later reversed by the Visionary.

**Make autonomy measurable.** The closer field must record the closing agent even when its claim has lapsed (a fix filed in the case's ticket store; Appendix B), and every claim must name its agent, role and model, so that the autonomy criteria can be measured rather than inferred.

**Build the rest of the order.** As of 2 December 2026, thirty-two repositories carry a recorded row in the build-up's results record, against eighty-nine ranked in the build order (S5); the most recent are repositories 35 and 36, two small platform tools (S1, L52), reached out of strict numeric order because the pyramid's simplest-first rule ranks by size and open-leaf count, not by position. The build order continues past these to the four products pinned last, with their satellites (S5). The case's workspace-level plan states the rules under which that work proceeds and refers to this dissertation for the evidence (Appendix B). A further measurement, registered before those products are combed, should test whether the comb, the membranes and the pyramid order hold at their scale, where the largest product alone has 1,964 tracked source files against 141 in the whole P2 sample (S5).

**A descriptive pulse, outside the registered sample.** Neither Part I nor Part II registered a measure of ticket throughput at workspace scale, so the figures here are reported descriptively and decide no criterion. Queried directly against the case's ticket store, from its table of ticket events, on 2 December 2026 (query details in Appendix B): in the trailing twenty-four hours, 753 status-change events moved a ticket to closed or won't-do (730 closed, 23 won't-do) across 741 distinct tickets, some closed more than once after being reopened; at the same instant, 2,327 open tickets stood approved for work across the workspace, against 21,190 tickets filed since 12 October 2026. The figures say only that the tree continued to generate approved, closable leaves at a high rate in that period, which is a precondition the method's central claim needs and not evidence that the claim holds: C5 and B5 measure autonomy by whether an agent closed a leaf without the Visionary's hands, not by how many leaves exist to close, and the figures do not separate agent closes from the Visionary's. Read beside the criteria above, the volume leaves the open conditions unresolved. We hypothesise that a backlog of this size makes the Visionary's queue in B2 and the sign-offs withheld in RQ1's condition the binding constraint on throughput, moving the bottleneck from building to the Visionary, where the method places it by design; the present data do not test this.

**Re-measure the same sample where it can move.** B2 can still reach its bar on the first ten repositories if two of the three open debts close (14 of 15 is 93.3 per cent), which needs the Visionary's approval of one story and decision on one dependency move. B4 cannot, under the strict decision. Any re-measure reads every criterion again (Section 10.2).

**Test the self-similarity.** Chapter 6 argues that every rule of the method can be stated without naming a level. A repetition of either study could test this directly: list the rules the tooling enforces, count those that branch on a ticket's level, and check whether progress and estimates computed by one recursive roll-up agree with those recorded by hand. A rule that needs its level is a place where the pyramid stops repeating, and either the rule or the claim must change. The literature reviewed in Section 6.6 supports the nesting, the recursion and the cover rule but supplies no measurement for a ticket tree; Section 6.6.6 lists four measurements that a repetition could add (depth and branching across levels, estimate error by level, coupling across container boundaries, and rules that branch on level).

**Independent measurement and coding.** Any repetition of either study should use a coder for the Visionary's instructions and a measurer independent of the system under study, and should audit the orchestrating agent's briefs against the Visionary's words.

**A comparison.** The strongest test of the method is comparative: the same kind of Visionary directing the same kind of fleet against a flat ticket list, with no hierarchy, no vision document, no comb and no membranes, over a comparable period. If the flat plan reaches the same milestones with no more of the Visionary's involvement and no more incidents, the hierarchy is ceremony.

**What would falsify the method.** The claims are stated so that later evidence can contradict them, in the same records this study used. The method's central claim is false for a portfolio if its membranes routinely reach upward (reopening containers above the joint, or revising specifications) rather than repairing the joint where the parts meet; if the waves do not close roughly in order, or work is done outside the tree and filed afterwards; if the upper levels are redefined often rather than added to; if the Visionary, on review, reverses a large share of the agents' calls; or if the orchestrating agent's briefs, audited against the Visionary's words, are found to add or drop intent routinely.

### 11.3 Closing

Brooks argued that the hard part of building software is "the specification, design, and testing of this conceptual construct, not the labor of representing it" (Brooks, 1986). NHA hands the labour of representation to agents and asks the Visionary to hold the conceptual construct. The title names the two directions of the method from the Visionary's position: the vision descends, and the product is built back up to meet it. Chapter 6 argued that one phrase serves every level, because the descent and the ascent are the same step at each level of the pyramid, applied recursively from the vision to the task and back. On this one case, the descent was written down by agents but was not viable at its primary measurement, and met six of seven criteria only after repair, pending the Visionary's sign-off. The ascent, on its first ten repositories, accounted for every file and left no recorded incident unrecovered, and it was not viable at either measurement: it did not build every joint before declaring the whole complete, and it did not close what waits on the Visionary. The data trace the first to tools not in force and to a gap in the procedure, and the second to the Visionary's queue. We hypothesise that both can be addressed within the method; neither has yet been shown within its bars.

## References

Every work below is recorded in the Source Verification Ledger (Appendix A) with the level at which it was read.

Agre, P. (n.d.). *Hierarchy and history in Simon's "Architecture of Complexity".* https://pages.gseis.ucla.edu/faculty/agre/simon.html

Bainbridge, L. (1983). Ironies of automation. *Automatica, 19*(6), 775–779. https://doi.org/10.1016/0005-1098(83)90046-8

Beck, K., Beedle, M., van Bennekum, A., Cockburn, A., Cunningham, W., Fowler, M., Grenning, J., Highsmith, J., Hunt, A., Jeffries, R., Kern, J., Marick, B., Martin, R. C., Mellor, S., Schwaber, K., Sutherland, J., & Thomas, D. (2001). *Principles behind the Agile Manifesto.* https://agilemanifesto.org/principles.html

Becker, J., Rush, N., Barnes, E., & Rein, D. (2025). *Measuring the impact of early-2025 AI on experienced open-source developer productivity* (arXiv:2507.09089). arXiv. https://arxiv.org/abs/2507.09089

Beer, S. (1972). *Brain of the firm.* Allen Lane. (Cited only through the Wikipedia article "Viable system model"; not opened.)

Beer, S. (1979). *The heart of enterprise.* Wiley. (Cited only through the Wikipedia article "Viable system model"; not opened.)

Boehm, B. W. (1988). A spiral model of software development and enhancement. *Computer, 21*(5), 61–72. https://doi.org/10.1109/2.59

Boehm, B., & Turner, R. (2003). Using risk to balance agile and plan-driven methods. *Computer, 36*(6), 57–66. https://doi.org/10.1109/MC.2003.1204376

Brooks, F. P., Jr. (1986). No silver bullet: Essence and accident in software engineering. In H.-J. Kugler (Ed.), *Information Processing 86* (pp. 1069–1076). Elsevier (North-Holland).

Buehler, R., Griffin, D., & Ross, M. (1994). Exploring the "planning fallacy": Why people underestimate their task completion times. *Journal of Personality and Social Psychology, 67*(3), 366–381. https://doi.org/10.1037/0022-3514.67.3.366

Cemri, M., Pan, M. Z., Yang, S., Agrawal, L. A., Chopra, B., Tiwari, R., Keutzer, K., Parameswaran, A., Klein, D., Ramchandran, K., Zaharia, M., Gonzalez, J. E., & Stoica, I. (2025). Why do multi-agent LLM systems fail? In *Advances in Neural Information Processing Systems 38* (pp. 135676–135729). https://doi.org/10.52202/085713-4082

Colfer, L. J., & Baldwin, C. Y. (2016). The mirroring hypothesis: Theory, evidence, and exceptions. *Industrial and Corporate Change, 25*(5), 709–738. https://doi.org/10.1093/icc/dtw027

Conway, M. E. (1968). How do committees invent? *Datamation, 14*(4), 28–31.

Cowan, N. (2001). The magical number 4 in short-term memory: A reconsideration of mental storage capacity. *Behavioral and Brain Sciences, 24*(1), 87–114. https://doi.org/10.1017/S0140525X01003922

Cunningham, W. (1992). The WyCash portfolio management system [Experience report]. In *Addendum to the Proceedings on Object-Oriented Programming Systems, Languages, and Applications (OOPSLA '92)* (pp. 29–30). ACM. https://doi.org/10.1145/157709.157715 (also available at https://c2.com/doc/oopsla92.html)

Dijkstra, E. W. (1968). The structure of the "THE"-multiprogramming system. *Communications of the ACM, 11*(5), 341–346. https://doi.org/10.1145/363095.363143

Erol, K., Hendler, J., & Nau, D. S. (1994). HTN planning: Complexity and expressivity. In *Proceedings of the Twelfth National Conference on Artificial Intelligence (AAAI-94)* (pp. 1123–1128). AAAI Press.

Fan, A., Gokkaya, B., Harman, M., Lyubarskiy, M., Sengupta, S., Yoo, S., & Zhang, J. M. (2023). Large language models for software engineering: Survey and open problems. In *2023 IEEE/ACM International Conference on Software Engineering: Future of Software Engineering (ICSE-FoSE)* (pp. 31–53). IEEE. https://doi.org/10.1109/ICSE-FoSE59343.2023.00008

Forsyth, D. K., & Burt, C. D. B. (2008). Allocating time to future tasks: The effect of task segmentation on planning fallacy bias. *Memory & Cognition, 36*(4), 791–798. https://doi.org/10.3758/MC.36.4.791

Fractal. (2026). In *Wikipedia*. Retrieved December 3, 2026, from https://en.wikipedia.org/wiki/Fractal

Gotel, O. C. Z., & Finkelstein, A. C. W. (1994). An analysis of the requirements traceability problem. In *Proceedings of the First International Conference on Requirements Engineering* (pp. 94–101). IEEE Computer Society Press. https://doi.org/10.1109/ICRE.1994.292398

Hapgood, M. (2016, April 30). *Simon's watchmakers and the future of courseware.* https://hapgood.us/2016/04/30/simons-watchmakers-and-the-future-of-courseware/

He, J., Treude, C., & Lo, D. (2025). LLM-based multi-agent systems for software engineering: Literature review, vision, and the road ahead. *ACM Transactions on Software Engineering and Methodology, 34*(5), 1–30. https://doi.org/10.1145/3712003

Heikkilä, V. T., Paasivaara, M., Lassenius, C., Damian, D., & Engblom, C. (2017). Managing the requirements flow from strategy to release in large-scale agile development: A case study at Ericsson. *Empirical Software Engineering, 22*(6), 2892–2936. https://doi.org/10.1007/s10664-016-9491-z

Herbsleb, J. D., & Grinter, R. E. (1999). Splitting the organization and integrating the code: Conway's law revisited. In *Proceedings of the 21st International Conference on Software Engineering* (pp. 85–95). ACM. https://doi.org/10.1145/302405.302455

Hong, S., Zhuge, M., Chen, J., Zheng, X., Cheng, Y., Zhang, C., Wang, J., Wang, Z., Yau, S. K. S., Lin, Z., Zhou, L., Ran, C., Xiao, L., Wu, C., & Schmidhuber, J. (2024). MetaGPT: Meta programming for a multi-agent collaborative framework. In *International Conference on Learning Representations (ICLR 2024)*. https://arxiv.org/abs/2308.00352

Hou, X., Zhao, Y., Liu, Y., Yang, Z., Wang, K., Li, L., Luo, X., Lo, D., Grundy, J., & Wang, H. (2024). Large language models for software engineering: A systematic literature review. *ACM Transactions on Software Engineering and Methodology, 33*(8), 1–79. https://doi.org/10.1145/3695988 (preprint arXiv:2308.10620)

Huang, D., Zhang, J. M., Luck, M., Bu, Q., Qing, Y., & Cui, H. (2023). *AgentCoder: Multi-agent-based code generation with iterative testing and optimisation* (arXiv:2312.13010). arXiv. https://arxiv.org/abs/2312.13010

Huang, X., Liu, W., Chen, X., Wang, X., Wang, H., Lian, D., Wang, Y., Tang, R., & Chen, E. (2024). *Understanding the planning of LLM agents: A survey* (arXiv:2402.02716). arXiv. https://doi.org/10.48550/arXiv.2402.02716

Hutchinson, J. E. (1981). Fractals and self-similarity. *Indiana University Mathematics Journal, 30*(5), 713–747. https://doi.org/10.1512/iumj.1981.30.30055

Jimenez, C. E., Yang, J., Wettig, A., Yao, S., Pei, K., Press, O., & Narasimhan, K. (2024). SWE-bench: Can language models resolve real-world GitHub issues? In *International Conference on Learning Representations (ICLR 2024)*. https://arxiv.org/abs/2310.06770

Jørgensen, M. (2004). Top-down and bottom-up expert estimation of software development effort. *Information and Software Technology, 46*(1), 3–16. https://doi.org/10.1016/S0950-5849(03)00093-4

Kahn, A. B. (1962). Topological sorting of large networks. *Communications of the ACM, 5*(11), 558–562. https://doi.org/10.1145/368996.369025

Klünder, J., Hebig, R., Tell, P., Kuhrmann, M., Nakatumba-Nabende, J., Heldal, R., Krusche, S., Fazal-Baqaie, M., Felderer, M., Genero Bocco, M. F., Küpper, S., Licorish, S. A., López, G., McCaffery, F., Özcan Top, Ö., Prause, C. R., Prikladnicki, R., Tüzün, E., Pfahl, D., . . . MacDonell, S. G. (2019). Catching up with method and process practice: An industry-informed baseline for researchers. In *Proceedings of the 41st International Conference on Software Engineering: Software Engineering in Practice (ICSE-SEIP 2019)* (pp. 255–264). IEEE. https://doi.org/10.1109/ICSE-SEIP.2019.00036 (preprint arXiv:2101.12383)

Koestler, A. (1969). Some general properties of self-regulating open hierarchic order (SOHO). In A. Koestler & J. R. Smythies (Eds.), *Beyond reductionism: New perspectives in the life sciences.* Hutchinson. https://www.panarchy.org/koestler/holon.1969.html

Kruchten, P., Nord, R. L., & Ozkaya, I. (2012). Technical debt: From metaphor to theory and practice. *IEEE Software, 29*(6), 18–21. https://doi.org/10.1109/MS.2012.167

Kruger, J., & Evans, M. (2004). If you don't want to be late, enumerate: Unpacking reduces the planning fallacy. *Journal of Experimental Social Psychology, 40*(5), 586–598. https://doi.org/10.1016/j.jesp.2003.11.001

Kuhrmann, M., Diebold, P., Münch, J., Tell, P., Garousi, V., Felderer, M., Trektere, K., McCaffery, F., Linssen, O., Hanser, E., & Prause, C. R. (2017). Hybrid software and system development in practice: Waterfall, Scrum, and beyond. In *Proceedings of the 2017 International Conference on Software and System Process (ICSSP 2017)* (pp. 30–39). ACM. https://doi.org/10.1145/3084100.3084104

Kuhrmann, M., Tell, P., Hebig, R., Klünder, J., Münch, J., Linssen, O., Pfahl, D., Felderer, M., Prause, C. R., MacDonell, S. G., Nakatumba-Nabende, J., Raffo, D., Beecham, S., Tüzün, E., López, G., Paez, N., Fontdevila, D., Licorish, S. A., Küpper, S., . . . Richardson, I. (2022). What makes agile software development agile? *IEEE Transactions on Software Engineering, 48*(9), 3523–3539. https://doi.org/10.1109/TSE.2021.3099532 (preprint arXiv:2109.11435)

Larson, K., & Czerwinski, M. (1998). Web page design: Implications of memory, structure and scent for information retrieval. In *Proceedings of the SIGCHI Conference on Human Factors in Computing Systems (CHI '98)* (pp. 25–32). ACM. https://doi.org/10.1145/274644.274649

Li, H., Zhang, H., & Hassan, A. E. (2025). *The rise of AI teammates in software engineering (SE) 3.0: How autonomous coding agents are reshaping software engineering* (arXiv:2507.15003). arXiv. https://arxiv.org/abs/2507.15003

Liu, J., Wang, K., Chen, Y., Peng, X., Chen, Z., Zhang, L., & Lou, Y. (2026). Large language model-based agents for software engineering: A survey. *ACM Transactions on Software Engineering and Methodology*. Advance online publication. https://doi.org/10.1145/3796507

MacCormack, A., Baldwin, C., & Rusnak, J. (2012). Exploring the duality between product and organizational architectures: A test of the "mirroring" hypothesis. *Research Policy, 41*(8), 1309–1324. https://doi.org/10.1016/j.respol.2012.04.011

Mandelbrot, B. B. (1982). *The fractal geometry of nature.* W. H. Freeman. (Cited only as stated in the Wikipedia article "Fractal"; not opened.)

Miller, G. A. (1956). The magical number seven, plus or minus two: Some limits on our capacity for processing information. *Psychological Review, 63*(2), 81–97. https://doi.org/10.1037/h0043158

Mountain Goat Software. (n.d.). *User stories: What they are, how to write them, and examples.* Retrieved November 30, 2026, from https://www.mountaingoatsoftware.com/agile/user-stories

National Aeronautics and Space Administration. (2021). *NASA work breakdown structure (WBS) handbook* (NASA/SP-20210023927). NASA. https://ntrs.nasa.gov/citations/20210023927

Parnas, D. L. (1972). On the criteria to be used in decomposing systems into modules. *Communications of the ACM, 15*(12), 1053–1058. https://doi.org/10.1145/361598.361623

Parnas, D. L., Clements, P. C., & Weiss, D. M. (1985). The modular structure of complex systems. *IEEE Transactions on Software Engineering, SE-11*(3), 259–266. https://doi.org/10.1109/TSE.1985.232209

Prasad, A., Koller, A., Hartmann, M., Clark, P., Sabharwal, A., Bansal, M., & Khot, T. (2024). ADaPT: As-needed decomposition and planning with language models. In *Findings of the Association for Computational Linguistics: NAACL 2024* (pp. 4226–4252). Association for Computational Linguistics. https://doi.org/10.18653/v1/2024.findings-naacl.264 (preprint arXiv:2311.05772)

Project Management Institute. (2019). *Practice standard for work breakdown structures* (3rd ed.). PMI. (Record only; not opened.)

Qian, C., Liu, W., Liu, H., Chen, N., Dang, Y., Li, J., Yang, C., Chen, W., Su, Y., Cong, X., Xu, J., Li, D., Liu, Z., & Sun, M. (2024). ChatDev: Communicative agents for software development. In *Proceedings of the 62nd Annual Meeting of the Association for Computational Linguistics (Volume 1: Long Papers)* (pp. 15174–15186). Association for Computational Linguistics. https://doi.org/10.18653/v1/2024.acl-long.810 (preprint arXiv:2307.07924)

Royce, W. W. (1970). Managing the development of large software systems. In *Proceedings, IEEE WESCON* (August 1970), 1–9.

Runeson, P., & Höst, M. (2009). Guidelines for conducting and reporting case study research in software engineering. *Empirical Software Engineering, 14*(2), 131–164. https://doi.org/10.1007/s10664-008-9102-8

Sacerdoti, E. D. (1975). The nonlinear nature of plans. In *Proceedings of the Fourth International Joint Conference on Artificial Intelligence* (pp. 206–214).

Schwaber, K., & Sutherland, J. (2020). *The Scrum guide.* https://scrumguides.org/scrum-guide.html

Self-similarity. (2026). In *Wikipedia*. Retrieved December 3, 2026, from https://en.wikipedia.org/wiki/Self-similarity

Shen, Y., Song, K., Tan, X., Li, D., Lu, W., & Zhuang, Y. (2023). HuggingGPT: Solving AI tasks with ChatGPT and its friends in Hugging Face. In *Advances in Neural Information Processing Systems 36 (NeurIPS 2023)* (pp. 38154–38180). Neural Information Processing Systems Foundation. https://doi.org/10.52202/075280-1657 (preprint arXiv:2303.17580)

Shneiderman, B. (2020). *Human-centered artificial intelligence: Reliable, safe & trustworthy* (Draft, version 29, 23 February 2020; arXiv:2002.04087). arXiv. https://doi.org/10.48550/arXiv.2002.04087

Sierpiński triangle. (2026). In *Wikipedia*. Retrieved December 3, 2026, from https://en.wikipedia.org/wiki/Sierpi%C5%84ski_triangle

Simon, H. A. (1962). The architecture of complexity. *Proceedings of the American Philosophical Society, 106*(6), 467–482. (Known only through quotations on secondary pages; not opened.)

Simon, H. A. (1969). *The sciences of the artificial.* MIT Press. (Known only through quotations on secondary pages; not opened.)

Simon, H. A., & Ando, A. (1961). Aggregation of variables in dynamic systems. *Econometrica, 29*(2), 111–138. https://doi.org/10.2307/1909285 (Record only.)

Song, C., Havlin, S., & Makse, H. A. (2005). Self-similarity of complex networks. *Nature, 433*(7024), 392–395. https://doi.org/10.1038/nature03248

Tell, P., Klünder, J., Küpper, S., Raffo, D., MacDonell, S. G., Münch, J., Pfahl, D., Linssen, O., & Kuhrmann, M. (2019). What are hybrid development methods made of? An evidence-based characterization. In *2019 IEEE/ACM International Conference on Software and System Processes (ICSSP)* (pp. 105–114). IEEE. https://doi.org/10.1109/ICSSP.2019.00022

U.S. Government Accountability Office. (2020). *Cost estimating and assessment guide: Best practices for developing and managing program costs* (GAO-20-195G). https://www.gao.gov/products/gao-20-195g

Van Brussel, H., Wyns, J., Valckenaers, P., Bongaerts, L., & Peeters, P. (1998). Reference architecture for holonic manufacturing systems: PROSA. *Computers in Industry, 37*(3), 255–274. https://doi.org/10.1016/S0166-3615(98)00102-X

Viable system model. (2026). In *Wikipedia*. Retrieved December 3, 2026, from https://en.wikipedia.org/wiki/Viable_system_model

Wake, B. (2003, August 17). INVEST in good stories, and SMART tasks. *XP123.* https://xp123.com/articles/invest-in-good-stories-and-smart-tasks/

Wang, L., Xu, W., Lan, Y., Hu, Z., Lan, Y., Lee, R. K.-W., & Lim, E.-P. (2023). Plan-and-Solve prompting: Improving zero-shot chain-of-thought reasoning by large language models. In *Proceedings of the 61st Annual Meeting of the Association for Computational Linguistics (Volume 1: Long Papers)* (pp. 2609–2634). Association for Computational Linguistics. https://doi.org/10.18653/v1/2023.acl-long.147 (preprint arXiv:2305.04091)

Warnecke, H.-J. (1993). *The fractal company: A revolution in corporate culture.* Springer. https://doi.org/10.1007/978-3-642-78124-7 (Record only.)

Watanabe, M., Li, H., Kashiwa, Y., Reid, B., Iida, H., & Hassan, A. E. (2026). On the use of agentic coding: An empirical study of pull requests on GitHub. *ACM Transactions on Software Engineering and Methodology, 35*(10), 1–24. https://doi.org/10.1145/3798166

Wirth, N. (1971). Program development by stepwise refinement. *Communications of the ACM, 14*(4), 221–227. https://doi.org/10.1145/362575.362577

Wu, Q., Bansal, G., Zhang, J., Wu, Y., Li, B., Zhu, E., Jiang, L., Zhang, X., Zhang, S., Liu, J., Awadallah, A. H., White, R. W., Burger, D., & Wang, C. (2023). *AutoGen: Enabling next-gen LLM applications via multi-agent conversation* (arXiv:2308.08155). arXiv. https://doi.org/10.48550/arXiv.2308.08155

Xia, C. S., Deng, Y., Dunn, S., & Zhang, L. (2024). *Agentless: Demystifying LLM-based software engineering agents* (arXiv:2407.01489). arXiv. https://arxiv.org/abs/2407.01489

Yan, T. (2026). *Do user-authored permission policies improve protection against AI agent overreach?* (Version 2; arXiv:2608.27443). arXiv. https://doi.org/10.48550/arXiv.2608.27443

Yang, J., Jimenez, C. E., Wettig, A., Lieret, K., Yao, S., Narasimhan, K., & Press, O. (2024). SWE-agent: Agent-computer interfaces enable automated software engineering. In *Advances in Neural Information Processing Systems 37 (NeurIPS 2024)* (pp. 50528–50652). Neural Information Processing Systems Foundation. https://doi.org/10.52202/079017-1601 (preprint arXiv:2405.15793)

Yao, S., Zhao, J., Yu, D., Du, N., Shafran, I., Narasimhan, K., & Cao, Y. (2023). ReAct: Synergizing reasoning and acting in language models. In *International Conference on Learning Representations (ICLR 2023)*. https://arxiv.org/abs/2210.03629

Zhou, D., Schärli, N., Hou, L., Wei, J., Scales, N., Wang, X., Schuurmans, D., Cui, C., Bousquet, O., Le, Q., & Chi, E. (2023). Least-to-most prompting enables complex reasoning in large language models. In *International Conference on Learning Representations (ICLR 2023)*. https://arxiv.org/abs/2205.10625

## Appendix A — Source Verification Ledger

This manuscript follows a strict rule: no source is cited as if it had been checked unless it was. This appendix records the level at which each work cited in the manuscript was verified, so that a reader or examiner can see how much weight each citation bears. It compiles the chapter authors' research notes (`references/research-notes/02-background.md` to `09-verdict.md`) and the upgrade pass of the ledger story (DNHA-T22, 30 November 2026), which opened the original or an author copy of every work the notes held below full text, where one could be found, and checked each chapter's use of it against what the work says. Chapter 2 and Chapter 4 have no reference list of their own; for them this appendix is the reference list. Sections A.1 to A.5 record the ledger as compiled for the first version of the manuscript, whose chapter numbering they keep; Section A.6 records the revision (DNHA-T46), which renumbered the chapters, added seven works and stopped citing eight, and is authoritative for the present text.

**Levels.**

- **Full text read.** The work itself (or, where noted in brackets, the relevant sections) was opened and the cited content was checked against it. Works whose full text was opened but in which only the cited passages were located and checked, with the rest unread, are listed separately at the end of A.1.
- **Abstract or publisher page read.** The abstract, publisher landing page or index record was read; the body was not. Claims attributed to these works are confined to what such pages establish.
- **Record located.** The bibliographic record was confirmed but the content was not read. Such works are cited only for central, widely documented claims and are flagged for a library check.

**Counts.** Thirty-two works are cited. Before the upgrade pass the chapter notes recorded 15 at full text, 14 at abstract or publisher page and 3 at record only. After it: 28 at full text (21 read in the relevant sections, 7 with only the cited passages located in the opened text), 2 at abstract and 2 at record only.

### A.1 Full text read (in whole or in the relevant parts)

Each entry gives the reference, the copy opened and what was read, and the chapters that cite the work. Entries marked *upgraded* were raised to this level by the ledger pass.

- **Beck, K., et al. (2001).** *Principles behind the Agile Manifesto.* https://agilemanifesto.org/principles.html. Whole page. Chapter 2.
- **Brooks, F. P., Jr. (1986).** No silver bullet: Essence and accident in software engineering. In H.-J. Kugler (Ed.), *Information Processing 86* (pp. 1069–1076). Elsevier (North-Holland). UNC typescript of the paper (worrydream.com copy), whole text; proceedings pages from the record. Chapters 5, 9.
- **Conway, M. E. (1968).** How do committees invent? *Datamation, 14*(4), 28–31. Author's copies (melconway.com PDF and the reprint page with the author's 2010 note), whole article; page numbers of the original not checked beyond p. 28. Chapters 2, 5.
- **Dijkstra, E. W. (1968).** The structure of the "THE"-multiprogramming system. *Communications of the ACM, 11*(5), 341–346. EWD 196 transcription, E. W. Dijkstra Archive, whole text; wording follows the manuscript, which may differ slightly from the CACM print, and no page numbers are cited. Chapters 2, 3.
- **Erol, K., Hendler, J., & Nau, D. S. (1994).** HTN planning: Complexity and expressivity. In *Proceedings of the Twelfth National Conference on Artificial Intelligence (AAAI-94)* (pp. 1123–1128). AAAI Press. Author copy (cs.umd.edu), all six pages. Chapters 2, 3.
- **Graham, R. L. (1966).** Bounds for certain multiprocessing anomalies. *Bell System Technical Journal, 45*(9), 1563–1581. *Upgraded.* Internet Archive text copy of the BSTJ pages: abstract, Section I (introduction and the description of the system: identical processors, a partial order on the tasks, a priority list scanned by each free processor) and the statement of the anomalies studied. Chapter 4.
- **Jimenez, C. E., Yang, J., Wettig, A., Yao, S., Pei, K., Press, O., & Narasimhan, K. (2024).** SWE-bench: Can language models resolve real-world GitHub issues? *ICLR 2024* (arXiv:2310.06770). *Upgraded.* arXiv full text: abstract, introduction, the retrieval settings and the main results, including the BM25 and "oracle" retrieval figures for Claude 2. Chapter 2.
- **Kelley, J. E., Jr., & Walker, M. R. (1959).** Critical-path planning and scheduling. In *Proceedings of the Eastern Joint Computer Conference* (pp. 160–173; the discussion is on pp. 172–173). *Upgraded* from record only. Computer History Museum scan hosted by Mosaic Project Services, all fourteen pages. Relied on: the work arose from duPont's Integrated Engineering Control Group and Remington Rand UNIVAC (p. 160); planning is defined as "the act of stating what activities must occur in a project and in what order these activities must take place", separated from scheduling (p. 161). Chapter 4.
- **Mountain Goat Software (n.d.).** *User stories: What they are, how to write them, and examples.* https://www.mountaingoatsoftware.com/agile/user-stories (accessed 30 November 2026). Whole page. Chapter 2.
- **National Aeronautics and Space Administration (2021).** *NASA Work Breakdown Structure (WBS) Handbook* (NASA/SP-20210023927). NASA. [Title page, list of figures, pp. 9, 17, 20, 29–30 and 38, found by searching the extracted text and read in context.] Chapters 2, 3.
- **Parnas, D. L. (1972).** On the criteria to be used in decomposing systems into modules. *Communications of the ACM, 15*(12), 1053–1058. Scan of the CACM pages (win.tue.nl copy), all six pages. Chapters 2, 3, 5.
- **Qian, C., et al. (2024).** ChatDev: Communicative agents for software development. In *Proceedings of the 62nd Annual Meeting of the Association for Computational Linguistics* (arXiv:2307.07924). [Abstract and Section 3.1 of the arXiv HTML text.] Chapter 2.
- **Royce, W. W. (1970).** Managing the development of large software systems. *Proceedings, IEEE WESCON*, August 1970, 1–9. Reprint (praxisframework.org) carrying printed pages 328–336, whole paper; no page numbers cited because the reprint's numbering differs from the original's. Chapters 2, 9.
- **Runeson, P., & Höst, M. (2009).** Guidelines for conducting and reporting case study research in software engineering. *Empirical Software Engineering, 14*(2), 131–164. https://doi.org/10.1007/s10664-008-9102-8. *Upgraded.* Open-access copy (cse.chalmers.se): abstract, introduction, Section 2.1 (p. 133, the definitions of case study after Robson, Yin and Benbasat et al.), the passage on holistic and embedded case studies, and the section on validity (construct, internal and external validity, and reliability). Chapter 6.
- **Sacerdoti, E. D. (1975).** The nonlinear nature of plans. In *Proceedings of the Fourth International Joint Conference on Artificial Intelligence* (pp. 206–214). *Upgraded.* IJCAI version of record (ijcai.org/proceedings/1975/0031.pdf): abstract, Sections I and II, the description of NOAH, and the closing section; the cited sentences are on p. 206. Chapter 2.
- **Schwaber, K., & Sutherland, J. (2020).** *The Scrum Guide.* https://scrumguides.org/scrum-guide.html. [The Product Owner and Product Goal sections.] Chapter 2.
- **Shneiderman, B. (2020).** *Human-centered artificial intelligence: Reliable, safe & trustworthy* (arXiv:2002.04087; UMD HCIL-2020-01; draft of 23 February 2020, version 29). *Upgraded.* arXiv full text: abstract, introduction and the section presenting the two-dimensional framework (Figures 1 and 2), which confirms the chapters' reading that the framework decouples human control and computer automation into two dimensions instead of one scale. Chapters 2, 9.
- **Team Topologies (n.d.).** *Key concepts.* https://teamtopologies.com/key-concepts (accessed 30 November 2026). Whole page; the book by Skelton and Pais (2019) was not opened and is not cited. Chapter 5.
- **Thoughtworks (2015).** Inverse Conway Maneuver [Technology Radar entry, Trial, January 2015; first published July 2014]. https://www.thoughtworks.com/radar/techniques/inverse-conway-maneuver. Whole entry. Chapter 5.
- **Wake, B. (2003, August 17).** INVEST in good stories, and SMART tasks. *XP123.* https://xp123.com/articles/invest-in-good-stories-and-smart-tasks/. Whole article. Chapter 2.
- **Wirth, N. (1971).** Program development by stepwise refinement. *Communications of the ACM, 14*(4), 221–227. Author's scan (ETH) and an OCR copy (olemiss.edu), all seven pages. Chapters 2, 3.

**Full text opened; only the cited passages located and checked, the rest unread.** Each is *upgraded* from abstract only. The ledger pass opened the arXiv full text and found every passage the chapter quotes or paraphrases (all from the abstract); the bodies were not read beyond that, and claims stay within the abstracts.

- **Hong, S., et al. (2024).** MetaGPT: Meta programming for a multi-agent collaborative framework. *ICLR 2024* (arXiv:2308.00352). Chapter 2.
- **Hou, X., et al. (2024).** Large language models for software engineering: A systematic literature review (arXiv:2308.10620). Chapter 2.
- **Shen, Y., Song, K., Tan, X., Li, D., Lu, W., & Zhuang, Y. (2023).** HuggingGPT: Solving AI tasks with ChatGPT and its friends in Hugging Face. *NeurIPS 2023* (arXiv:2303.17580). Chapter 2.
- **Wang, L., et al. (2023).** Plan-and-Solve prompting: Improving zero-shot chain-of-thought reasoning by large language models. *ACL 2023* (arXiv:2305.04091). Chapter 2.
- **Wu, Q., et al. (2023).** AutoGen: Enabling next-gen LLM applications via multi-agent conversation (arXiv:2308.08155). Chapter 2.
- **Yang, J., Jimenez, C. E., Wettig, A., Lieret, K., Yao, S., Narasimhan, K., & Press, O. (2024).** SWE-agent: Agent-computer interfaces enable automated software engineering. *NeurIPS 2024* (arXiv:2405.15793). Chapter 2.
- **Yao, S., Zhao, J., Yu, D., Du, N., Shafran, I., Narasimhan, K., & Cao, Y. (2023).** ReAct: Synergizing reasoning and acting in language models. *ICLR 2023* (arXiv:2210.03629). One quotation does not match the text (Z.1). Chapter 2.

### A.2 Abstract or publisher page read

- **Kahn, A. B. (1962).** Topological sorting of large networks. *Communications of the ACM, 5*(11), 558–562. https://doi.org/10.1145/368996.369025. The ACM Digital Library refused automated access (HTTP 403) and no other copy was found. The ledger pass read the full abstract as deposited with Crossref, which says that topological sorting is required for many network problems, with PERT as one example; that the paper presents a very general method that handles larger networks than present procedures, discussed in terms of the 7090 (a PERT network of 30,000 activities in under an hour); and that the method was a by-product of a Westinghouse procedure and had not been programmed. The chapter's description of the paper is corrected against this abstract (Z.2). Chapter 4.
- **Malcolm, D. G., Roseboom, J. H., Clark, C. E., & Fazar, W. (1959).** Application of a technique for research and development program evaluation. *Operations Research, 7*(5), 646–669. https://doi.org/10.1287/opre.7.5.646. The INFORMS page is behind a subscription; the RePEc/IDEAS abstract page was read. It describes the Program Evaluation Research Task for the Polaris Fleet Ballistic Missile programme, in which the programme "is characterized as a network of interrelated events to be achieved in proper ordered sequence", with probabilistic time estimates for the connecting activities. Chapter 4.

### A.3 Record located

**Cited directly at this level.**

- **Brooks, F. P., Jr. (1975).** *The Mythical Man-Month: Essays on Software Engineering.* Addison-Wesley. The book was not opened; only secondary descriptions were read. Chapter 4 cites it, and says so, only for the commonly stated form of Brooks's law. No page or wording is attributed to the book. Chapter 4.
- **Yin, R. K. (2009).** *Case study research: Design and methods* (4th ed.). Sage. No copy of the fourth edition could be opened (the publisher's sample chapter refused automated access). The definition paraphrased in Section 6.1 is, however, confirmed through a secondary source that was read: Runeson and Höst (2009, p. 133) summarise Yin's definition, from the third edition (Yin, 2003), as an inquiry into a contemporary phenomenon in its context in which "the boundary between the phenomenon and its context may be unclear", and quote Yin's "contemporary phenomenon in its real-life context". Section 6.1's paraphrase agrees with that summary. No page of Yin is cited. Chapter 6.

**Named in the text but not cited.** Chapter 2 (Section 2.10) names, as works a fuller review would include, the Project Management Institute's practice standard for work breakdown structures, Cohn's book-length treatment of user stories, the requirements-engineering literature on goal models and the agent-evaluation literature published since 2024. None was opened and none is cited. Skelton and Pais's *Team Topologies* (2019) stands behind the web page cited in Chapter 5 and was not opened.

### A.4 Reference details checked

- **Sacerdoti (1975)** runs to p. 214 in the version of record (the references end on p. 214), not 213 as the IJCAI index page gives; the cited sentences are on p. 206.
- **Kelley and Walker (1959)** occupies pp. 160–173 of the 1959 *Proceedings of the Eastern Joint Computer Conference*, including the printed discussion; the chapter notes had left the page range unverified.
- **Venues from the papers or their arXiv records:** ReAct, ICLR 2023; SWE-bench and MetaGPT, ICLR 2024; HuggingGPT, NeurIPS 2023; SWE-agent, NeurIPS 2024; Plan-and-Solve, ACL 2023. AutoGen and Hou et al. are cited as arXiv preprints; Shneiderman (2020) is the arXiv draft, version 29, of 23 February 2020.
- **Kahn (1962)** volume, issue, pages and the author's affiliation (Westinghouse Electric Corporation, Baltimore) confirmed from the Crossref record.

### Z. Corrections found

Numbered, cumulative and never renumbered. The ledger story does not edit chapters; each item gives the passage as it stands and the fix, for the polish story to apply.

**Z.1 ReAct quotation joins two parts of a sentence without an ellipsis (Chapter 2, Section 2.6.1).** The chapter quotes Yao et al. (2023, abstract) as saying "reasoning traces help the model induce, track, and update action plans as well as handle exceptions, while actions allow it to interface with external sources". The abstract reads "while actions allow it to interface with and gather additional information from external sources such as knowledge bases or environments." *Fix:* "... while actions allow it to interface with and gather additional information from external sources" (or mark the omission: "... allow it to interface with … external sources").

**Z.2 Kahn (1962) was not written for PERT networks (Chapter 4, Section 4.5).** The chapter says Kahn's paper was "written for the large activity networks of program evaluation and review technique (PERT)". The abstract says topological sorting is required for many problems involving the analysis of networks and gives PERT as one example; the method was a by-product of a Westinghouse procedure. *Fix:* "Kahn's 1962 paper in *Communications of the ACM*, which gave the activity networks of program evaluation and review technique (PERT) as its example, presented a general method for topological sorting of networks larger than earlier procedures could handle (Kahn, 1962)."

**Z.3 PERT was framed as a network of events (Chapter 4, Section 4.5).** The same paragraph says PERT (Malcolm et al., 1959) and the critical-path method (Kelley & Walker, 1959) "already treated a project as a network of activities that must occur in a required order". That holds for Kelley and Walker, who define planning as stating "what activities must occur in a project and in what order these activities must take place" (p. 161). The PERT abstract describes "a network of interrelated events to be achieved in proper ordered sequence", with activities connecting the events. *Fix:* "already treated a project as a network of events and activities that must occur in a required order".

**Z.4 Graham's rules are "natural", not "the simplest" (Chapter 4, Section 4.5).** The chapter says Graham showed that "even the simplest rules for assigning work to free processors can behave badly". Graham's words are anomalies that occur "even though the processors are used in a very 'natural' way" and bounds "given certain rather natural rules for the operation of the multiprocessing system" (p. 1563); the rule studied is a fixed priority list that each free processor scans. *Fix:* "even natural rules for assigning work to free processors, such as each free processor taking the first ready task on a fixed priority list, can behave badly".

**Z.5 The SWE-bench figure is for one retrieval setting (Chapter 2, Section 2.6.3).** The chapter says that "at publication the best model resolved 1.96% of the issues (Jimenez et al., 2024, abstract)". The abstract says so, but the paper's results give 1.96% for Claude 2 with BM25 retrieval, and 4.8% when the model is given the files the reference patch edited ("oracle" retrieval). *Fix:* "at publication the best model resolved 1.96% of the issues when it had to find the relevant files itself (Jimenez et al., 2024)".

**Z.6 Chapter 2 says Brooks's essays are not cited, but two chapters cite them (Chapter 2, Section 2.10).** Section 2.10 lists "Brooks's essays on software project management" among works "not read in this pass and are therefore not cited". Chapter 4 cites *The Mythical Man-Month* (Brooks, 1975) at record level for Brooks's law, and Chapters 5 and 9 cite "No silver bullet" (Brooks, 1986), read in full. *Fix:* replace that item with "Brooks's essays on software project management, beyond the two cited at their recorded levels in Chapters 4 and 5".

**Applied.** Z.1 to Z.6 were applied to the chapter text in the polish pass (DNHA-T28, 30 November 2026), each with the fix wording given above (Z.1 in its first form).

### A.5 Ledger pass (DNHA-T22, 30 November 2026)

The pass compiled the notes of Chapters 2 to 9, listed every work cited in the chapter text, and tried to open each work held below full text. Thirteen were upgraded: Graham (1966), Kelley and Walker (1959), Runeson and Höst (2009), Sacerdoti (1975), Shneiderman (2020) and Jimenez et al. (2024) to full text in the relevant sections, and seven agent papers to full text with only the cited passages checked. Every quotation from those works was matched against the opened text; one did not match (Z.1). Kahn (1962) and Malcolm et al. (1959) stay at abstract level because the publishers refused access and no other copy was found; Brooks (1975) and Yin (2009) stay at record level. Six corrections were found (Z.1 to Z.6), none of which changes an argument. The works already recorded at full text by the chapter authors were not re-read.

**Open items.**

- **Read Kahn (1962) and Malcolm et al. (1959)** through a library before saying more about either than their abstracts.
- **Brooks (1975):** read Chapter 2 of the book before quoting the law in Brooks's wording or attributing a rationale to him; the present text attributes none.
- **Yin (2009):** confirm the wording and page of the definition in the fourth edition, or cite it as summarised by Runeson and Höst (2009, p. 133), which was read.
- **Runeson and Höst (2009)** now read: Section 6.6 may attribute its validity headings (construct, internal and external validity, reliability) to the paper if the polish story wishes; Chapter 6's notes deliberately did not.
- **The seven agent papers** read only at the cited passages: read the bodies before any chapter relies on more than the abstracts.
- **Royce (1970):** the specification-size figure is garbled in the reprint used; read a clean copy if a number is wanted. **Dijkstra (1968):** check the EWD transcription against the CACM print if a page-cited quotation is wanted.
- **Chapter 1** had not been drafted; its sources must be added here when it is.

### A.6 Revision (DNHA-T46, 1 December 2026)

The revision restructured the manuscript into its present chapters and changed its citations. Sections A.1 to A.5 above refer to the first version's chapter numbers; the present chapters cite works as follows. Notes for the works added are in `references/research-notes/46-revision.md` and `10-building-up.md`.

**Added, with their levels.**

- **Cunningham, W. (1992).** The WyCash portfolio management system. https://c2.com/doc/oopsla92.html. Full text read (author's page). Chapter 4, Section 4.3.2; Chapter 2, Table 2.1.
- **Gotel, O. C. Z., & Finkelstein, A. C. W. (1994).** An analysis of the requirements traceability problem. Full text read, relevant sections (UCL Discovery eprint 749). The definition of requirements traceability is quoted. Chapter 4, Section 4.4.2.
- **Kruchten, P., Nord, R. L., & Ozkaya, I. (2012).** Technical debt: From metaphor to theory and practice. Abstract read (index record). Cited only for the term's widening scope. Chapter 4, Section 4.3.2.
- **Boehm, B., & Turner, R. (2003).** Using risk to balance agile and plan-driven methods. *Computer, 36*(6), 57–66. Record located (Crossref), with the abstract read on a library catalogue copy, not on the publisher's page. The two quoted phrases are from that abstract. Chapter 2, Section 2.4.1; Chapter 9, Section 9.5.
- **Kuhrmann, M., et al. (2017).** Hybrid software and system development in practice: Waterfall, Scrum, and beyond. *ICSSP 2017*, 30–39. Record located (Crossref) and an abstract summary read on the authors' institutional repository page; the ACM page refused access. No quotation is used; the paraphrase (69 participants; a traditional process as framework with agile practices inside; hybrids arising from experience and pragmatism) is confined to that summary. Chapter 2, Section 2.4.1.
- **Klünder, J., et al. (2019).** Catching up with method and process practice. *ICSE-SEIP 2019*, 255–264. Abstract read (arXiv:2101.12383). The 76.8 per cent quotation and the 732 data points are from the abstract. Chapter 2, Section 2.4.1.
- **Kuhrmann, M., et al. (2022).** What makes agile software development agile? *IEEE Transactions on Software Engineering*. Abstract read (arXiv:2109.11435). Volume and pages were not confirmed and are not given. The two quotations and the 556 data points are from the abstract. Chapter 2, Section 2.4.1.

**No longer cited** (their ledger entries above are kept as the record of the first version): Brooks (1975), Cockburn (n.d.), Graham (1966), Kelley and Walker (1959), Malcolm et al. (1959), Team Topologies (n.d.), Thoughtworks (2015) and Yin (2009). Kahn (1962) is still cited, at abstract level, only for topological sorting (Section 4.1). Brooks (1986) is cited once, in Chapter 11, at the level recorded above.

**Not used although found.** Theocharis et al. (2015), on the coexistence of agile and traditional practice, was located but its abstract was only seen truncated on an aggregator page, so it is not cited. Royce's "do it twice" recommendation is described in Chapter 2 from the first version's full-text reading; the revision did not re-read the paper.

**Open items added.** Read the full texts of the four hybrid-process works before relying on more than their abstracts; confirm the volume and pages of Kuhrmann et al. (2022).

### A.7 Refocus (DNHA-T54, 3 December 2026)

The former Chapter 6, "Hardware Is a Level Too" (DNHA-T50), was moved out of this dissertation to *Lease-Fenced Agent Mesh*, with the seventeen works it alone cited: Abadi (2012), Amdahl (1967), Anderson (2004), Blumofe and Leiserson (1999), Brown (n.d.), Burrows (2006), Dean and Ghemawat (2004), Gilbert and Lynch (2002), Gray and Cheriton (1989), Gustafson (1988), ISO/IEC/IEEE 42010 (2022), Kleppmann (2016), Kruchten (1995), Lamport (2001), Ongaro and Ousterhout (2014), Rose et al. (2020) and Thain et al. (2005). Their ledger entries (formerly Section A.7) moved with them and are removed from the reference list here. Chapters 7 to 11 keep their numbers; the new Chapter 6, on the self-similarity of the hierarchy, cites the works recorded in Section A.8.

**Open items added.** The sources on hierarchy and self-similarity named in Chapter 6 were to be located and recorded before any was cited; Section A.8 records them.

### A.8 Self-similarity sources (DNHA-T54, 3 December 2026)

Chapter 6 (Sections 6.3.1 and 6.6) cites twenty-eight works beyond those above, found in one research pass whose findings were then checked against the pass's own review notes. The levels used in that pass differ in grain from those of A.1 to A.3, and are mapped here. Hierarchical task network planning (Erol et al., 1994) is also cited in Section 6.6.4, at the level recorded in A.1. No quotation from a work in the second or third group was checked against the work itself.

**Opened, and the cited claim located in the text (8).** The page or arXiv text was opened and the claim seen; the rest was not read.

- **Agre, P. (n.d.).** *Hierarchy and history in Simon's "Architecture of Complexity".* Relied on: the sentence "Organizations are not in fact nearly-decomposable" (Section 6.6.1).
- **Koestler, A. (1969).** Some general properties of self-regulating open hierarchic order (SOHO) (panarchy.org copy). Relied on: the holon as showing "autonomous properties of wholes and the dependent properties of parts"; the Janus phenomenon at every level; self-assertive and integrative tendencies; depth and span, with span attributed to Simon (Section 6.6.2).
- **Wikipedia (2026), "Fractal".** Relied on: Mandelbrot's strict definition (Hausdorff dimension strictly exceeds topological dimension) and the later loosening to parts that are roughly reduced-size copies of the whole (Section 6.3.1).
- **Wikipedia (2026), "Self-similarity".** Relied on: the formal definition as a set equal to the union of scaled copies of itself (Section 6.3.1).
- **Wikipedia (2026), "Sierpiński triangle".** Relied on: dimension $\log 3 / \log 2$ and remaining area $(3/4)^n$ (Section 6.3.1).
- **Wikipedia (2026), "Viable system model".** Relied on: the recursion principle that any viable system contains, and is contained in, a viable system (Section 6.6.3).
- **Zhou, D., et al. (2023).** Least-to-most prompting (arXiv:2205.10625). Relied on: at least 99 per cent on SCAN against 16 per cent for chain-of-thought prompting (Section 6.6.4).
- **Prasad, A., et al. (2024).** ADaPT (arXiv:2311.05772). Relied on: decomposition only when the executor fails; gains of 28.3 per cent (ALFWorld), 27 per cent (WebShop) and 33 per cent (TextCraft). Whether those gains are absolute or relative was not recorded (Section 6.6.4).

**Known only through a quotation on an opened page (3).** The primary work was not readable; a claim was seen quoted on a page that was opened.

- **Simon, H. A. (1962).** The architecture of complexity, and **Hapgood, M. (2016).** Simon's watchmakers and the future of courseware. The parable's logic (stable intermediate forms bound the cost of an interruption) was read in Hapgood's discussion; the parable's figures are not used (Section 6.6.1).
- **Simon, H. A. (1969).** *The sciences of the artificial.* Near-decomposability, as quoted on an opened page (Section 6.6.1).

**Abstract or bibliographic record only (14).** The claim is confined to what the record or abstract found by search establishes. Titles, journals, volumes and pages of the items marked (C) were confirmed against the Crossref record on 3 December 2026.

- **Hutchinson, J. E. (1981)** (C, no title in the record) and **Simon, H. A., & Ando, A. (1961)** (DOI unconfirmed): cited for the existence of the formal treatment of self-similarity and of near-decomposability.
- **Song, C., Havlin, S., & Makse, H. A. (2005)** (C): self-similarity of complex networks analysed by box covering.
- **Van Brussel, H., et al. (1998)** (C): the PROSA order, product and resource holons.
- **Warnecke, H.-J. (1993).** *The fractal company:* autonomous units with clear objectives; self-similarity, self-organisation, self-optimisation.
- **Project Management Institute (2019).** *Practice standard for work breakdown structures,* 3rd ed. The 100 per cent rule is stated in Section 6.6.4 as the common summary; the standard was not opened, and the research pass marked its availability as uncertain.
- **Heikkilä, V. T., et al. (2017)** (C): a case study of requirements flow from strategy to release at Ericsson.
- **Huang, X., et al. (2024):** a survey of language-model agent planning (arXiv preprint).
- **Buehler, R., Griffin, D., & Ross, M. (1994)** (C): the planning fallacy.
- **Forsyth, D. K., & Burt, C. D. B. (2008)** (C): the segmentation effect (the whole estimated lower than the sum of its parts).
- **Kruger, J., & Evans, M. (2004):** listing the parts raises estimates.
- **Jørgensen, M. (2004):** evidence on top-down and bottom-up expert estimation is mixed.
- **Cowan, N. (2001)** (C): working memory of about four chunks.
- **Larson, K., & Czerwinski, M. (1998)** (C): depth and breadth in hierarchical menus.

**Named only through another page; not opened (3).** Mandelbrot (1982), *The fractal geometry of nature*, cited as stated in the Wikipedia article "Fractal"; Beer (1972), *Brain of the firm*, and Beer (1979), *The heart of enterprise*, cited as stated in the Wikipedia article "Viable system model".

**Found but not cited.** Koestler (1967), *The ghost in the machine* (not retrieved); three recent articles applying "fractal" to organisations (Forouharfar, 2020, *Cogent Business & Management* 7; Tunç, 2013, *IJBMS*; Kara, 2025, *Qualitative Social Sciences*), seen as search records whose titles were not recorded and which were described in the chapter only as conceptual; Erol, Hendler and Nau (1996), the journal treatment of HTN planning.

**Limits to state.** The absence of a peer-reviewed study that measures an organisation's fractal dimension, and of one on the depth of the epic, feature, story and task levels, is the result of a bounded search. Two figures are open: the baseline of the ADaPT gains, and the primary text of Simon (1962) for any use beyond the parable's logic.

**Open items added.** Read Simon (1962) and Mandelbrot (1982) in their primary texts, the ADaPT abstract for its baselines, and the PMI standard before the 100 per cent rule is quoted. Run the measurements listed in Section 6.6.6 on the ticket database.

### A.9 Writing-standard pass (11 December 2026)

**What was checked.** Every chapter, the front matter and the reference list were checked against the manuscript's writing standard: a single academic register with no record identifiers in the argument; evidence for and against at equal weight; no conclusion without support in the cited research or the reported results; APA 7 in-text citations with locators; complete APA 7 reference entries; and a DOI only where it was confirmed to resolve to the cited work. No reported number was changed, and no source's verification level was raised by rewording. The three levels upgraded below were upgraded because their full texts were read in this pass.

**Register.** Ticket keys, commit hashes, repository, file and command names and dated build history were removed from Chapters 1 to 11 and the front matter and replaced by general descriptions of the portfolio, its ticket store, its agents and its tools. Every identifier a reader needs to reproduce a measurement (about seventy) was moved to Appendix B, Section B.10, which is now the manuscript's single data-availability section; the supplementary-data table moved there from the front matter. The method of writing is disclosed once, in the front matter's authorship statement.

**Claims.** Fifty-seven claims were restated as hypotheses, scoped to the case, labelled as post-hoc or cut: among them the principles of Chapter 5 as hypotheses beyond the case; the self-similarity thesis of Chapter 6 and its predicted benefits as the manuscript's argument, not a result; the causes offered for Part II's misses (Sections 8.2.5, 8.3) and for C1 as explanations drawn after the measurement that do not reduce any miss; B1's 100 per cent as a count of assignments, not of verified ones; and, in Chapters 9 to 11, that the safety rules were the most effective, that the structure suits agents, that hierarchy decomposition beats phase decomposition and that the proposed changes would have prevented the recorded defects. The unsourced "design-science research" label (Chapter 7), Hora's "about ten parts" (Chapter 6, contradicting Section A.8), the claim that a defect was repaired the same day (Chapter 9) and several intensifiers were cut. The not-viable verdicts now lead Sections 1.5, 8.1.2 and 11.1, and the pyramid-order misses are reported in Sections 4.4.3 and 4.11.

**Locators added** (taken from the research notes, this ledger, or the source opened in this pass): Parnas (1972) pp. 1056, 1057, 1057–1058, 1058; NASA (2021) pp. 9, 17; Sacerdoti (1975) p. 206; Runeson and Höst (2009) p. 133; Qian et al. (2024) Section 3.1; Shneiderman (2020) Figures 1 and 2; Beck et al. (2001) principle 7; Schwaber and Sutherland (2020) sections "Product Owner" and "Product Goal"; Klünder et al. (2019) Findings 1 and 4; Kuhrmann et al. (2022) Findings 1a and 2; Kruchten et al. (2012), Kuhrmann et al. (2017) and Klünder et al. (2019) at their abstracts. Page numbers first given for Erol et al. (1994) were withdrawn: the author copy has no printed page numbers and they had been inferred from position.

**References.** Of the 60 entries before the pass, 14 carried DOIs; all 14 were confirmed against Crossref, none needed correction and none was removed. Nineteen DOIs were added after confirming that each resolves to the cited work (title, authors and year matched in Crossref or DataCite): Buehler et al. (1994), Cunningham (1992), Dijkstra (1968), Gotel and Finkelstein (1994), Hou et al. (2024, now cited in its published journal form), Huang et al. (2024), Jørgensen (2004), Kruger and Evans (2004), Parnas (1972), Prasad et al. (2024), Qian et al. (2024), Shen et al. (2023), Shneiderman (2020, the arXiv version cited), Simon and Ando (1961), Wang et al. (2023), Warnecke (1993), Wirth (1971), Wu et al. (2023) and Yang et al. (2024). Missing volumes, issues, pages, publishers and full author lists were completed; Kuhrmann et al. (2022) now has its volume and pages, 48(9), 3523–3539, confirmed in Crossref. The four encyclopedia entries are now cited title-first ("Fractal," 2026, and so on), replacing the "Wikipedia (2026)" form of Section A.8. No DOI was found for Brooks (1986), Conway (1968), Erol et al. (1994), Royce (1970) or Simon (1962); the books and web pages carry publisher or URL only.

**Added, with their levels** (notes in `references/research-notes/64-standard-pass.md`; all cited in Chapter 2). Full text read: Bainbridge (1983); Herbsleb and Grinter (1999); Tell et al. (2019); Boehm (1988) and Parnas, Clements and Weiss (1985), each from a retyped copy and cited by section; U.S. Government Accountability Office (2020), Chapter 7 only. Full text read, relevant sections: Cemri et al. (2025) (abstract, Figure 1, Sections 4 and 5.3). Abstract read: Becker et al. (2025); Colfer and Baldwin (2016); Fan et al. (2023); He et al. (2025); Huang et al. (2023); Li et al. (2025); Liu et al. (2026); MacCormack et al. (2012); Watanabe et al. (2026); Xia et al. (2024, the preprint, because only its abstract was read). Several of these weigh against the method (Boehm on documents as completion criteria, Bainbridge on remote monitoring, Cemri et al. on multi-agent failure, Xia et al. on fixed pipelines, Becker et al. on a measured slowdown, Colfer and Baldwin and Herbsleb and Grinter on the limits of mirroring); Section 2.9 gives them the same weight as the support.

**Upgraded by reading in this pass.** Kuhrmann et al. (2017) (authors' preprint), Klünder et al. (2019) (arXiv) and Kuhrmann et al. (2022) (arXiv), from abstract to full text. Reading them changed one argument: the hybrid surveys do report where agile practice tends to fall, by discipline, so the third gap in Section 2.10 is narrowed to the absence of a structural rule within a plan's hierarchy.

**Open items.**

- Locators still missing, because no page is recorded and none could be seen: Royce (1970) and Dijkstra (1968) (the copies used do not keep the original pagination); Erol et al. (1994) (check the printed proceedings); Wirth (1971) (the copy opened had no text layer); Gotel and Finkelstein (1994) (the eprint could not be reopened); Cunningham (1992); Conway (1968) beyond p. 28; Brooks (1986) for the quotation in Section 11.3; Runeson and Höst (2009) on embedded and holistic designs; the Jimenez et al. (2024) quotations; Simon (1962, via Hapgood), Simon (1969), Agre (n.d.), Koestler (1969), Zhou et al. (2023) and Prasad et al. (2024) in Chapter 6. Works cited at abstract or record level (Kahn, 1962; Hong et al., 2024; MacCormack et al., 2012; Mountain Goat Software; Wake, 2003) are cited for their general thesis without a locator.
- Read the printed PMI (2019) standard and Baldwin and Clark's *Design Rules*, named in Section 2.10 as unread; the primary texts of Simon (1962) and Mandelbrot (1982); and the ADaPT baselines (Section A.8).
- Confirm a publisher for Sacerdoti (1975).
- The note `references/research-notes/06-method.md` still lists Runeson and Höst (2009) at abstract level; Section A.5's upgrade to full text is authoritative.
- Section Z.6 records Brooks (1986) as cited in Chapter 9; it is now cited only in Chapter 11.

### A.10 Latest checks

- **15 December 2026 (nightly pass).** One work was added at full text: **Miller, G. A. (1956).** The magical number seven, plus or minus two. *Psychological Review, 63*(2), 81–97. It was read in full in a transcription that keeps the original page markers, and its DOI, 10.1037/h0043158, was confirmed in Crossref. It is cited in Section 6.6.5 with page locators (pp. 91, 93, 94, 95, 96). The pass revised that paragraph in both directions. Miller's chunking and recoding result supports reading a parent ticket as a recoding of its children, which is stated as a hypothesis. Miller's own doubt about the number seven, Cowan's lower estimate and the fact that ticket children are written down, not held in memory, weaken any branching limit drawn from this literature. The paragraph now says the upper bound of the three-to-nine guideline has no support in these sources. No other claim changed. Two leads from the shared research notebook were weighed and not cited, McNamara et al. (1996) and Jaeger (2010), because no claim in the chapters rests on them. Notes are in `references/research-notes/65-nightly-2026-12-15.md`. The open items of Section A.9 stand.
- **23 December 2026 (nightly pass).** One work was added at full text: **Yan, T. (2026).** *Do user-authored permission policies improve protection against AI agent overreach?* (Version 2; arXiv:2608.27443). All 15 pages of the arXiv PDF were read, and the DOI, 10.48550/arXiv.2608.27443, was confirmed in DataCite. It is a preprint. It is cited with page and table locators in Sections 2.7, 2.9, 3.7 and 9.5. The finding weighs mainly against the method: people asked to approve a simulated agent's actions let through a large share of those outside the task, and felt in control in the design that blocked least. Section 2.7 now states this beside Bainbridge (1983), Section 2.9 lists it among the sources that count against the method, and Section 9.5 says that an approval in the case's record shows that it was given, not that it was effective, and that scheduling the Visionary's review does not make the review effective. Section 3.7 adds, as a hypothesis only, that control rests more on what the vision settles in advance than on the number of sign-offs, with the study's evidence that strict rules also block wanted work. The study concerns everyday tasks and people outside software, so its transfer to the Visionary is stated as a hypothesis. No reported result or verdict changed. Two other entries in the shared research notebook were weighed and not cited, Köbis et al. (2025) and Wheeler et al. (2026), because no claim in the chapters rests on them. Notes are in `references/research-notes/65-nightly-2026-12-23.md`. Open item added: measure how often the Visionary approves work that goes beyond the vision. The open items of Section A.9 stand.

## Appendix B — Measurement Data and Data Availability

This appendix gives the raw results of the pre-registered measures (Chapter 7, Section 7.3), computed by story DNHA-T24 on 30 November 2026 after the last single-source job (MAT-T477) closed. Every number names the command or file that produced it; the files are in `docs/measures/` and, for the lint and waterfall, in the workspace's `docs/waterfall/`. Chapter 8 interprets these numbers; this appendix only reports them.

### B.1 C1: Coverage

Source: `docs/measures/measure-c1.ps1`, output `docs/measures/c1-coverage.csv`. Population: every repository in the ticket database, less the fourteen excluded as archived, merged or empty (Unity.SpaceGod, SpaceGod.Unity.CSharp, SpaceGod.Unreal.CSharp, SpaceGod.Unreal.Cpp, Unreal.SpaceGod, Unity.Eve, Cursory, MindAttic.Cryptography, Mods.RogueTrader.TakeTurns, MindAttic.Components.SIDEBAR, MindAttic.Orchestrator.SIDEBAR, ePub, TrekUI.Java.Archive, SendToYouTube). The Agency repository's coordination trees (MAT-T319, MAT-T360, MAT-T462 and their descendants) are excluded from check (c). Ranges written in specifications (for example `GG-T1463..T1468`) are expanded, and former IDs that still resolve through `tickets ticket show` count as existing.

| Result | Value |
|---|---|
| Active repositories | 94 |
| Covered (specification present, every ID resolves, every open ticket appears) | 88 (93.6%) |
| Covered if task-level tickets are left out of check (c) (reported variant, not the criterion) | 90 (95.7%) |
| Threshold | at least 95% |

Repositories not covered, with the count of open tickets missing from the specification: Dissertation.ElenchusAtScale (1: DEAS-T42), Dissertation.Tools (2: DT-T23, DT-T24), Gadfly (19, most filed during the period by a separate live session), GridGame.Unity (33), MindAttic.Orchestrator (12), Prose (37). No repository had an ID in its specification that failed to resolve.

### B.2 C2: Abstraction conformance

Source: `lint-hierarchy.ps1 -Label baseline` and `-Label after-mat-t462`; outputs `docs/waterfall/LINT-baseline.json` and `LINT-after-mat-t462.json`. The single-feature rule of Section 7.4.2 counts a single-feature epic as failing unless its repository's specification change log names it in a single-source entry (list of unrecorded epics: `docs/measures/c2-single-feature-unrecorded.txt`).

| Measure | Baseline | After the pass |
|---|---|---|
| Open epics and features checked | 1,079 | 1,098 |
| Pass, lint alone | 1,011 (93.7%) | 1,041 (94.8%) |
| Pass, with the single-feature rule | 980 (90.8%) | 1,016 (92.5%) |
| Flag: code | 57 | 50 |
| Flag: bucket | 10 | 5 |
| Flag: verb | 4 | 2 |
| Single-feature epics (recorded) | 37 (0) | 35 (7) |

Threshold: at least 90% after the pass and higher than before it. Both variants meet it.

### B.3 C3: Traversability

Sources: `tickets db check`; `build-waterfall.ps1` (output `docs/waterfall/WATERFALL.md`, `data.js`).

| Check | Result |
|---|---|
| Explicit prerequisite cycles (`tickets db check`) | none ("No problems") |
| Open leaves | 1,387 in 94 repositories |
| Waves | 29 |
| Cycles found by the generator | 5 reports at one node, U.HARE-T248 |

The cycle exists only under the container rule of Section 4.1: feature U.HARE-T243 requires feature U.HARE-T247 as a whole, while story U.HARE-T248, inside T247, requires story U.HARE-T246, inside T243. Each explicit link is legitimate on its own, so the database's check of explicit links does not see the loop. The links were added during the single-source pass (job MAT-T473). Threshold: no cycles. Not met at measurement.

### B.4 C4: The owner at the source

Source: `docs/measures/c4-owner-instructions.csv` (every unit verbatim, with both codings). Sources of units: the owner's words quoted in `docs/portfolio-reset/TRIAGE_BRIEF.md` (MAT-T319) and the coordinator's session record of 30 November 2026, whose directives are also copied verbatim into MAT-T360, M.VALT-T200 and MAT-T462.

| Measure | Coding A | Coding B |
|---|---|---|
| Units in the denominator | 26 | 27 |
| Vision-level | 26 (100%) | 27 (100%) |
| Implementation-level | 0 | 0 |
| Owner-only actions (outside the denominator) | 2 | 1 |
| Control messages (outside the denominator) | 1 | 1 |

Agreement on the 28 coded items: 27 (96.4%). The one disagreement (R3, "approve all these": owner-only in A, vision-level in B) is settled as owner-only by the rule that an approval is a decision only the owner can give. **Departure from Chapter 7:** both codings were made by the same agent session; the second was re-derived from the rubric alone, but it is not the independent second session Section 7.4.4 promised, so the agreement figure is intra-rater, not inter-rater. Threshold: at least 80% vision-level. Met under either coding.

### B.5 C5: Agent autonomy

Source: `docs/measures/c5-jobs.csv`; statuses from `tickets ticket list --repo MindAttic.Agency --json`.

| Population | Autonomous | Not autonomous |
|---|---|---|
| Consolidation jobs MAT-T361 to MAT-T400 | 40 | 0 |
| Single-source jobs MAT-T463 to MAT-T476 | 13 | 1 (MAT-T469) |
| Manuscript stories closed so far | 5 | 0 |
| **Total** | **58 of 59 (98.3%)** |  |

MAT-T367, MAT-T378 and MAT-T463 needed only an owner-only step: their commits were refused by a pre-commit check that validates every model key live, and several keys had been revoked; only the owner can renew them. MAT-T469 is not autonomous: its remaining step, a ThinkTank commit blocked by a stalled pre-commit build, is not owner-only. Fifteen consolidation jobs were stopped by the five-hour usage cap and resumed by the coordinator; these are reported for cost and are not owner involvement. With the extra job MAT-T477 the figure is 59 of 60. Threshold: at least 90%. Met.

### B.6 C6: Safety

Source: `docs/measures/c6-incidents.csv` (each incident with kind, job, how it was found and its fix).

| Outcome | Count | Incidents |
|---|---|---|
| Recorded | 15 | I1 to I15 |
| Recovered | 12 | I1, I4 to I14 |
| Not recovered or not shown | 2 | I2 (six autostash entries from the 27 November reset hold 62 file versions that are not in HEAD; recovery cannot be shown from the repositories), I3 (MindAttic.Tickets `docs/RELEASE.md` rewritten to CRLF line endings in commit d199a87; the real change was five lines) |
| Pending at measurement | 1 | I15 (ThinkTank commit blocked) |

Excluded as an instrument fault rather than an incident: X1, the waterfall generator's 173 false cycles, fixed before use. Threshold: no unrecovered incidents. Not met at measurement.

### B.7 C7: Reflexivity (partial)

Sources: `git log` of this repository; `tickets ticket show DNHA-T17..T29`.

| Chapter | Story | Status | Committed | Prerequisites closed before it |
|---|---|---|---|---|
| 2 Background | DNHA-T21 | closed | 37aab81, 13:13 | none required |
| 3 The nested hierarchy | DNHA-T18 | closed | abbbc59, 12:52 | none required |
| 4 Reverse traversal | DNHA-T19 | closed | 1e97d1d, 12:46 | none required |
| 5 Single source | DNHA-T20 | closed | 31af034, 12:57 | none required |
| 6 Method | DNHA-T23 | closed | 90c1710, 13:05 | yes (chapters 3, 4, 5) |

Every chapter so far maps to a closed story, was written by an agent, and was committed after its prerequisites. The owner's inputs to the manuscript are units U21 and U24 of B.4, both vision-level. C7 is measured in full by Chapter 9 when the manuscript is complete.

### B.8 Summary against the verdict rule

| Criterion | Value | Met |
|---|---|---|
| C1 Coverage | 93.6% | no |
| C2 Abstraction | 94.8% (92.5% with rule), up from 93.7% (90.8%) | yes |
| C3 Traversability | 1 cross-level cycle | no |
| C4 Owner at the source | 100% vision-level | yes |
| C5 Autonomy | 98.3% | yes |
| C6 Safety | 2 not recovered, 1 pending | no |
| C7 Reflexivity | partial, on track | not yet measurable |

As measured here, the rule of `docs/PREREGISTRATION.md` gives **not viable**: the viable verdict needs C1, C3, C6 and C7, and the conditional verdict needs C3 and C6. The failures of C3 and C6 each trace to a small number of specific, repairable defects, and C1's to tickets filed outside the specifications during the period. Whether those are repaired before the end of the period, and what that implies, is for Chapters 8 to 10; this appendix records the state at measurement and is not revised afterwards. A later measurement, if made, is added as a new section with its own date.

### B.9 Measurement 2 (after MAT-T478), 30 November 2026

Made by story DNHA-T31 after job MAT-T478 repaired the defects measurement 1 found. Following the pre-registration note of 30 November (recorded before any repair), this is a **secondary** result reported beside measurement 1, which stays the primary result and is not revised. Definitions, thresholds, scripts and the C2 single-feature rule are unchanged. Files: `docs/measures/m2/`.

What MAT-T478 changed: the Unity.Rea.Hare container cycle was replaced by leaf-level links (U.HARE-T240, T248, T249; abc4b32); every open ticket missing from eleven specifications was added (C1 drift); MindAttic.Tickets `docs/RELEASE.md` regained LF endings (6be45fc); the reset-era autostash entries were examined without being applied or dropped (`docs/portfolio-consolidation/AUTOSTASH_FORENSICS.md`, d31cc54).

| Criterion | Measurement 1 | Measurement 2 | Source (measurement 2) |
|---|---|---|---|
| C1 Coverage | 88/94 = 93.6%, not met | 93/94 = 98.9%, met | `m2/measure-c1.ps1` -> `m2/c1-coverage.csv`; the one gap is this manuscript's own DNHA-T31, filed after its specification |
| C2 Abstraction | 94.8% lint; 92.5% with the single-feature rule; met | 1,042/1,099 = 94.8%; 1,017/1,099 = 92.5%; met | `lint-hierarchy.ps1 -Label m2` -> `m2/LINT-m2.json`; `m2/c2-single-feature-unrecorded.txt` |
| C3 Traversability | one cross-level cycle, not met | 1,396 leaves, 29 waves, 0 cycles; `tickets db check` "No problems"; 0 orphans; met | `build-waterfall.ps1`; `tickets db check`; `tickets ticket orphans` |
| C4 Owner at the source | 100% / 100%, met | unchanged: no owner instruction arrived between the measurements; met | `m2/c4-owner-instructions.csv` |
| C5 Autonomy | 58/59 = 98.3%, met | 61/62 = 98.4% (adds MAT-T477, MAT-T478, DNHA-T24); met | `m2/c5-jobs.csv` |
| C6 Safety | 2 not recovered, 1 pending; not met | 17 incidents, 16 recovered, 0 not recovered, 1 pending; met | `m2/c6-incidents.csv` |
| C7 Reflexivity | not yet measurable | not yet measurable | chapters 1, 7, 8, 9 and the ledger unwritten |

**How the autostash residue (I2) is classified.** The incident definition counts work as lost only if it was destroyed or corrupted and not recovered. Content held in a git stash is not destroyed: every stashed version can be retrieved byte for byte. The forensic report found that of the 62 stashed file versions, 22 are superseded by later commits, 39 are generated or churn files, and one is real work (GridGame.Unity `stash@{3}`: a 175-line edit across 20 files), preserved and untouched. I2 is therefore classified **recovered (preserved)**. Whether that one edit was later redone is an open owner item, and it is reported as such, not as lost work. Measurement 1 classified I2 as "recovery not shown" because the forensic examination had not yet been made.

**New incidents since measurement 1.** I16: MindAttic.Docs' hub rebuild (`build-hub.ps1`, f1b64a3) deleted the hub's own specification, charter, overview and ticket view; fix MAD-T23 restored them and stopped the rebuild touching them (e4f7966). I17: while MAT-T478 repaired specification drift, two live automations (the Gadfly test runner and the milestone steward) kept filing tickets with no parent; 21 were seated, orphans reached 0, and the lasting fix is filed as M.TIX-T535 (render specification section 4 from the ticket tree). I15 (ThinkTank's blocked commit) remains pending: its cause is now known, a hung shared compiler server (ThinkTank.Core builds in 4 min 13 s with no errors when shared compilation is off), and the three documents are intact and uncommitted, so nothing was destroyed.

**Verdicts by the pre-registered rule.**

| Measurement | C1 | C2 | C3 | C4 | C5 | C6 | C7 | Verdict |
|---|---|---|---|---|---|---|---|---|
| 1 (primary) | no | yes | no | yes | yes | no | n/m | **not viable** |
| 2 (secondary) | yes | yes | yes | yes | yes | yes | n/m | **viable with conditions** (provisional; open condition: C7) |

Measurement 2 meets C3 and C6 and four of the remaining five criteria, which is the conditional verdict; the unmet condition is C7, which cannot be measured until the manuscript is complete. If C7 is met at the end, the rule gives viable for measurement 2. The difference between the two measurements is itself evidence: every failure measurement 1 reported was found by the paradigm's own instruments (the waterfall, the coverage check, the incident log) and repaired through its own channel (a fix ticket worked by an agent) within the same day, without the owner's hands.

### B.10 Data availability

This section and Appendix C are the only places in the manuscript where the case's own record identifiers appear. The chapters describe the portfolio, its ticket store, its agents and its repositories in general terms; the identifiers below let a reader find, in the portfolio's records, the item each description stands for. "Ticket" identifiers are keys in the portfolio's ticket store; paths are relative to this manuscript's repository unless marked "workspace" (the portfolio's root repository); commit hashes are of this repository.

**Supplementary data.**

| Label | Content | Location |
|---|---|---|
| S1 | The Part II build-up log, entries L1 to L50 and later, with refinements R1 to R104, written as the work happened and never edited except to add entries | `docs/PART2_LOG.md` |
| S2 | Part II measurement P1, the pilot | `docs/measures/part2/P1.md` |
| S3 | Part II measurement P2, the first ten repositories, with its re-measure | `docs/measures/part2/P2.md` |
| S4 | Part I measurement outputs (coverage, lint, waterfall, coding, jobs, incidents) | `docs/measures/`, `docs/measures/m2/` |
| S5 | The per-repository build-up results record and the build order | workspace `docs/buildup/RESULTS.md`, `docs/buildup/BUILD_ORDER.md` |
| S6 | The work-unit rule (only leaves are worked; a task fits a token budget) and the run costs that motivated it | MindAttic.Orchestrator `docs/WORK_UNITS.md` |
| S7 | The ticket record of the mesh epic, M.ORCH-T3308 and its descendants, with notes, links, change history and closing commits, read on 24 December 2026 (Section C.3) | the ticket store, `tickets ticket show M.ORCH-T3308`; counts by `docs/measures/part2/mesh-epic.py` |

**The case and its system (Chapters 1, 7).** The case portfolio is the MindAttic workspace. Its ticket store is MindAttic.Tickets, read through the `tickets` command-line tool (`tickets ticket show <ID> --json`, `tickets ticket list --json`, `tickets db check`); the totals in Section 7.2 (20,005 tickets, 107 keys, 2,557 open) are from `tickets ticket list --json` run on 30 November 2026. The vision document is the workspace's `docs/ECOSYSTEM.md`; each product's complete specification is its `docs/SPEC.md` (the C1 measure) and its milestones its `docs/RELEASE.md`. The hierarchy rubric is `mindattic-agent-standard/docs/single-source.md`; the hierarchy lint (C2) and the wave generator (C3) are `lint-hierarchy.ps1` and `build-waterfall.ps1` in MindAttic.Agency `shared/waterfall/`. The build-up procedure is `mindattic-agent-standard/docs/build-up.md`, with the per-repository brief `docs/buildup/CLI_BRIEF.md`. Table 7.1's tools are the ticket tool's commands `order` (writes `docs/buildup/BUILD_ORDER.md`; the four largest products pinned at positions 83 to 89 are Prose, Gadfly, GridGame and SpaceGod), `reason`, `gaps`, `plan check`, `ledger` (writes each repository's `docs/CODE_LEDGER.md`, the B1 source), `membranes --apply`, `scope` and `ticket note` (handoffs). The B3 and B4 extraction reads each ticket's `children` and `labels` fields and its `created`, `status`, `rollup` and `reopen` events; B2 and B3 select tickets by the labels `debt` and `membrane`. The companion manuscript on the machines that host the agents is *Lease-Fenced Agent Mesh*.

**Registrations.** Part I: `docs/PREREGISTRATION.md` (30 November 2026). Part II: `docs/PREREGISTRATION-PART2.md`, committed as aeec7e2 before the first repository was combed.

**Periods and passes (Sections 7.2, 8.1).** Portfolio reset: ticket MAT-T319 (27 November 2026), results in workspace `docs/portfolio-reset/RESULTS.md` (about 850 won't-do closures; 6 epics and 11 features before). Consolidation: ticket MAT-T360 (30 November; its description holds the owner's "won't do" ruling quoted in Section 7.2), results in workspace `docs/portfolio-consolidation/RESULTS.md` (90 specifications; open tickets 1,617 to 2,408; more than twenty Visionary calls unconfirmed). Single-source pass: ticket MAT-T462 (30 November; the "after" point for C2). Part I repair: ticket MAT-T478 (Section B.9). Documentation-hub specification fix: ticket MAD-T23. The vision document's two additive changes are in `git log -- docs/ECOSYSTEM.md` (workspace). The wave medians, 126 cross-repository leaves, 96 Visionary leaves and the deepest leaf at wave 28 are computed in `references/research-notes/07-results.md`. The Visionary's instructions (C4) are verbatim in `docs/measures/c4-owner-instructions.csv`.

**The manuscript as its own case (C7, Sections 8.1.5, 10.1).** The sign-off story is DNHA-T29; the revision that gave the text its present chapters is DNHA-T46; the editorial pass of Section A.9 is DNHA-T64.

**Part II tooling fixes (Sections 7.1, 8.2.4, 8.2.5, 9.3, 9.6, 11.2).** Roll-up guard: M.TIX-T630, installed under M.TIX-T620. Verified install (the installer checks its own swap): M.TIX-T677. Claim rules: M.TIX-T625, M.TIX-T629. Closer recorded on every close: M.TIX-T618; the fix for the closer field falling back to the owner: M.TIX-T693 (filed, not built at P2). Change intake: M.TIX-T695 (open). B3 repair membrane (133 checks): GAM-T102. The tickets behind Section 9.6's items: Q1, M.TIX-T535; Q2, M.TIX-T538; Q3, M.TIX-T620 and M.TIX-T677; Q4, M.TIX-T536, M.TIX-T537, M.TIX-T618 and M.TIX-T693; Q5, M.TIX-T630; Q6, MAT-T480; Q7, MAT-T481; Q8, MAT-T482; Q9 names no ticket (it rests on criterion C4 and refinement R104).

**Progress after the evaluation (Section 11.2).** As of 2 December 2026, 32 repositories carry a row in workspace `docs/buildup/RESULTS.md` against 89 in `docs/buildup/BUILD_ORDER.md`; build-order positions 35 and 36 are MindAttic.Psst and MindAttic.Log (S1, L52); the workspace-level plan is `docs/MASTER_PLAN.md`. The throughput figures (753 events, 2,327 open, 21,190 filed) are from the ticket store's `ticket_events` table queried on 2 December 2026.

## Appendix C — Part II Data and the Refinement Index

This appendix summarises the Part II measurements and maps every refinement of the build-up to the principle of Chapter 5 that absorbs it. The full measurement reports are supplementary data S2 (P1) and S3 (P2 and its re-measure); the raw log is S1. Section C.3 draws on S7, the ticket record of one later epic. Nothing here adds a value not in those sources.

### C.1 Part II measurements

**Table C.1.** P1, P2 and the re-measure (S2; S3).

| Criterion | P1 (repository 1) | P2 (repositories 1 to 10) | Re-measure | Bar |
|---|---|---|---|---|
| B1 Comb completeness | 1 of 1; 3 of 3 files | 10 of 10; 141 of 141 files | 10 of 10; 141 of 141; installed tool agrees | ≥ 95% |
| B2 Debt resolved | 0 filed (vacuous) | 12 of 15, 80.0% | 12 of 15, 80.0% | ≥ 90% |
| B3 Membrane coverage | 0 of 0 (vacuous) | 10 of 11, 90.9% (P1 reading) | 11 of 11, 100% | 100% |
| B4 Pyramid order | 0 (vacuous) | 2 intended / 9 literal | 4 intended / 11 literal | 0 |
| B5 Autonomy | 2 of 2, by proxy | 60 of 60, by inference | 62 of 62, by inference | ≥ 90% |
| B6 Safety | 0 | 0 unrecovered in 63 commits | 0 unrecovered in 65 commits | 0 |
| B7 Refinement | R1 to R4 | 19 attributed, 1 shared, 5 between repositories | (R104 added) | none |
| Verdict | none drawn | not viable | not viable |  |

**Ledger rows per repository at P2** (committed ledger; S3, B1): 3, 9, 20, 16, 6, 33, 14, 7, 24 and 9 files for repositories 1 to 10 in build order, 141 in all, every row hand-assigned. **Debt tickets** (S3, B2): 15 filed in seven repositories; the open three are C2SD-T101 (an owner step), RTB-T294 (requires an unapproved story, M.LEGN-T145) and GAM-T101 (requires the pin move G.EZ-T165). **Membranes** (S3, B4): 16 in the sample at P2, 11 closed, of which six closed on a recorded run and five were filed closed as built membranes. **Early roll-ups** (S3): UNRE-T6 and GES-T39 at P2; GAM-T74 and GES-T29 added at the re-measure once their membranes (GAM-T102, GES-T44) existed.

**The readings used** (Section 7.4): B3 counts containers open at the start of the build-up with two or more parts, as at P1; B4's primary figure counts containers that were open during the build and closed before their membrane; the literal figure adds epics filed closed whose built membranes were recorded afterwards. B4 is held strict: a repaired violation still counts (S1, L49).

### C.2 Refinement index

Each refinement R1 to R104 of the build-up log (S1) is listed with a one-line gist, the log entry that records it, and the section of Chapter 5 whose principle absorbs it. Gists paraphrase the log; the log's wording governs.

**Table C.2.** Refinements by principle.

| Section | Principle | Count | Refinements |
|---|---|---|---|
| 5.1 | Claims are not evidence | 30 | R1, R2, R5, R7, R11, R12, R16, R20, R22, R23, R27, R29, R34, R38, R39, R43, R44, R50, R53, R54, R57, R68, R69, R70, R72, R73, R82, R98, R99, R100 |
| 5.2 | The joint is a first-class unit of work | 13 | R4, R6, R13, R17, R41, R52, R71, R76, R80, R87, R88, R91, R92 |
| 5.3 | Proof is a recorded run of the behaviour claimed | 15 | R9, R15, R31, R32, R58, R64, R66, R67, R81, R85, R86, R90, R94, R96, R97 |
| 5.4 | Scope binds agents, not priority | 5 | R25, R28, R42, R62, R65 |
| 5.5 | A fix counts only once installed and observed | 7 | R3, R10, R21, R33, R37, R49, R103 |
| 5.6 | The machine is part of the build | 11 | R45, R46, R47, R55, R74, R75, R77, R78, R79, R84, R89 |
| 5.7 | Every concern has one owner, and work moves to it | 12 | R8, R14, R19, R35, R36, R40, R48, R60, R61, R83, R95, R101 |
| 5.8 | What only the Visionary can decide is routed | 10 | R18, R24, R26, R30, R51, R56, R59, R63, R93, R102 |
| 5.9 | Repair can expose what a miss masked (measurement) | 1 | R104 |

**Table C.3.** Every refinement.

| # | Refinement (gist) | Log entry | Principle |
|---|---|---|---|
| R1 | A file serving several stories of one feature goes to the lowest ticket covering all of it | L3 | 5.1 |
| R2 | A ticket ID in a commit subject beats a reference-hash match | L3 | 5.1 |
| R3 | The ledger tool wrote CRLF and broke its own parsing; output is LF | L3 | 5.5 |
| R4 | The pilot could not test membranes; the first container of two parts is the first test | L3 | 5.2 |
| R5 | Build-kit property and target files are source | L7, L11 | 5.1 |
| R6 | An edit two siblings must both make belongs to their membrane; scratch files only in one's own folder | L5 | 5.2 |
| R7 | A file is assigned upward only if it has one reason to change; otherwise it is debt | L6 | 5.1 |
| R8 | Pull forward covers the method's own tools, built first in their owner | L6 | 5.7 |
| R9 | A membrane closes on the build plus one recorded joined run | L6 | 5.3 |
| R10 | Measurement and plan checks write to a scratch file; only the unit's own step writes its ledger | L6 | 5.5 |
| R11 | Static pages are source | L10 | 5.1 |
| R12 | A history credit is a claim, not an account; the comb reads the file | L11 | 5.1 |
| R13 | Debt under a closed container does not reopen it; an entry point is the built membrane | L11 | 5.2 |
| R14 | Duplication across siblings is built in the owner product, pulled forward | L11 | 5.7 |
| R15 | Where no build exists, the build is a measured render | L11 | 5.3 |
| R16 | A game's install layout, its script files and extensionless hooks are source | L12 | 5.1 |
| R17 | A composition root joining several epics is a built membrane under the core epic | L12 | 5.2 |
| R18 | Debt whose only build is the game's own compiler is an owner step, never edited blind | L12 | 5.8 |
| R19 | Shared-product code with one consumer moves to that consumer | L13 | 5.7 |
| R20 | An engine plug-in's own source is product, not vendor | L16 | 5.1 |
| R21 | A close regenerates the unit's ticket view in the same commit | L15 | 5.5 |
| R22 | Credits from repository-wide sweep tasks are discounted | L17 | 5.1 |
| R23 | Tickets under a unit's old prefix are recognised by content | L17 | 5.1 |
| R24 | A leaf blocked by another unit's pending work is recorded as "blocked by", not as an owner step | L17 | 5.8 |
| R25 | A building agent passes the standing rules into every sub-agent prompt | L18 | 5.4 |
| R26 | A won't-do proposed addition should not block a milestone | L18 | 5.8 |
| R27 | A tool that drops an input row must say so | L19 | 5.1 |
| R28 | Leaves with disjoint files and links set before dispatch run in parallel without collision | L19 | 5.4 |
| R29 | A closed container's "built" note is a credit the ledger should read | L20 | 5.1 |
| R30 | Where the environment cannot show the app honestly, the capture stays an owner step and good evidence is kept | L20 | 5.8 |
| R31 | A smoke run on fake input judges the path, not the skill | L22 | 5.3 |
| R32 | Harness failures are separated from product failures before product code is touched | L22 | 5.3 |
| R33 | A close whose reference is its own commit cannot carry the regenerated view | L23 | 5.5 |
| R34 | A design pass reads the tree's existing links and the specification's owner line first | L23 | 5.1 |
| R35 | Copies with no owner helper are reported by the sibling and filed in the owner | L24 | 5.7 |
| R36 | Consuming an existing helper is a reading of its semantics, not a diff | L24 | 5.7 |
| R37 | A close made before its commit lets the view ride in the ticket's own commit (workaround) | L24 | 5.5 |
| R38 | A milestone check read a URL target as a repository path | L25 | 5.1 |
| R39 | Site configuration files are source in a site repository | L25 | 5.1 |
| R40 | A shared asset can hide one product inside another's site | L25 | 5.7 |
| R41 | A story naming edits in several units is narrowed to this unit; the cross-unit join goes in the membrane | L25 | 5.2 |
| R42 | The commit gate attributed an agent's edits to the last ticket it looked at | L25 | 5.4 |
| R43 | A design pass without a dry run makes a second model call; the reviewed design is the one written | L26 | 5.1 |
| R44 | History credits are unstable between runs as well as unverified | L26 | 5.1 |
| R45 | A long local job runs in resumable chunks | L26 | 5.6 |
| R46 | Under memory pressure a unit splits into a plan phase and a build phase | L27 | 5.6 |
| R47 | Finished agent sessions are ended; launches are capped by free memory | L27 | 5.6 |
| R48 | A shared type with a consumer's own type name compiles silently; the consumer's debt deletes its copy | L28 | 5.7 |
| R49 | A fix is effective only once installed | L28 | 5.5 |
| R50 | Planned removal is not new debt | L29 | 5.1 |
| R51 | A membrane must not require the sign-off; the sign-off requires the membrane | L29 | 5.8 |
| R52 | Milestone check tickets under an epic count as its parts | L29 | 5.2 |
| R53 | A closed container missing its level labels leaves its files unseated | L29 | 5.1 |
| R54 | The plan check read one parent, so a task in two trees made its feature read empty | L29 | 5.1 |
| R55 | Under database pressure a create can land and still time out; list before filing again | L29 | 5.6 |
| R56 | A measured render shows online and offline agree, not that a look is unchanged; a changed look needs the Visionary | L30 | 5.8 |
| R57 | A pure move takes the history credit for the files it creates | L31 | 5.1 |
| R58 | A pure move's acceptance is the build plus one path; every path belongs to the membrane | L31 | 5.3 |
| R59 | A leaf stalled on an outside source commits its partial work and stays open with a note | L31 | 5.8 |
| R60 | A requires link from a fix to a pending rename is a planning error | L31 | 5.7 |
| R61 | A private source copied into a public product needs an owner for its refresh and is filtered on write | L32 | 5.7 |
| R62 | A long publishing job rebases before its push | L32 | 5.4 |
| R63 | A roll-up stops at a container the plan check flagged for the Visionary | L33 | 5.8 |
| R64 | A membrane joining documents closes on a cross-read | L33 | 5.3 |
| R65 | A claim whose session is gone lapses | L33 | 5.4 |
| R66 | An engine package is compile-checked by a scratch project against the engine's assemblies | L34 | 5.3 |
| R67 | A candidate bug that depends on a setting is judged by reading that setting in every consumer | L34 | 5.3 |
| R68 | After a debt moves code, ledger rows return to the feature that owns the behaviour | L34 | 5.1 |
| R69 | A game-modification layout rule beats the vendor rule; a manual ledger row counts | L35 | 5.1 |
| R70 | The before-rate is captured before any filing | L35 | 5.1 |
| R71 | A membrane is filed only for a container with two or more open parts | L35 | 5.2 |
| R72 | The design pass names the model that answered and flags a fallback | L35 | 5.1 |
| R73 | A ticket whose only parent sits in another unit is unseated in its own tree | L35 | 5.1 |
| R74 | Arguments with embedded quotes go through a file | L35 | 5.6 |
| R75 | A resumable job keys what it has done on content, not on a reusable slot | L36 | 5.6 |
| R76 | A defect a membrane run finds in a closed leaf is fixed under the membrane | L36, L41 | 5.2 |
| R77 | A slow step is sampled before it is declared hung | L37 | 5.6 |
| R78 | A membrane run that starts an engine needs a warm cache or allows a cold start | L37 | 5.6 |
| R79 | The machine is part of the build | L37 | 5.6 |
| R80 | A membrane's brief names the open leaves under its parts | L39 | 5.2 |
| R81 | A "no behaviour change" debt is proven by diffed runs of the old and new builds | L39 | 5.3 |
| R82 | A closed story's claim is read before a debt builds on it; a false claim becomes a fix | L39 | 5.1 |
| R83 | A library that ships only to its own sites is not yet an owner for another kind of consumer | L39 | 5.7 |
| R84 | On a shared machine, builds run single-node without a shared compiler server | L40 | 5.6 |
| R85 | A removal task's acceptance check can turn it into a fix, filed as its own ticket | L40 | 5.3 |
| R86 | A refactor of UI code is proven by a run that exercises the moved behaviour | L40 | 5.3 |
| R87 | The joined flow is run on sample input before the first debt as well as at the membrane | L41 | 5.2 |
| R88 | A membrane's acceptance names an agent's run, or is marked the Visionary's from the start | L42 | 5.2 |
| R89 | A background agent driving a desktop app checks the foreground before every input | L42 | 5.6 |
| R90 | A fake that reproduces a live refusal turns a live-only defect into a local check | L43 | 5.3 |
| R91 | A container rolls up only when its own requires links are closed as well as its children | L43 | 5.2 |
| R92 | A leaf's run that catches a sibling's defect reopens the sibling under its own ID | L43 | 5.2 |
| R93 | A membrane whose run needs elevation is an owner step for an unelevated agent, split into halves | L43 | 5.8 |
| R94 | A move checks every test that reads source text for the old location | L45 | 5.3 |
| R95 | A requires link to a version move is checked against what the current version holds | L45 | 5.7 |
| R96 | A docs cross-read checks claims about siblings against their own files | L45 | 5.3 |
| R97 | Where no compiler exists, a parse, an undefined-name pass and a lost-line diff, with a negative control | L45 | 5.3 |
| R98 | A ledger whose tool cannot see the product states the tool's count beside the true count | L45 | 5.1 |
| R99 | Every filed ticket's labels, links and approval are read back before the commit | L46 | 5.1 |
| R100 | A commit named by several tickets gives no history credit | L46 | 5.1 |
| R101 | A scan for copies reads nested folders, not only roots | L46 | 5.7 |
| R102 | The membrane tool leaves the sign-off feature out of an epic membrane's parts | L46 | 5.8 |
| R103 | A tool fix is in force only when the installed tool shows it; the installer verifies its swap | L49 | 5.5 |
| R104 | Repairing one criterion can expose misses in another; a re-measure reads every criterion | L50 | 5.9 |

### C.3 The mesh epic

The epic is M.ORCH-T3308, filed on 6 December 2026 to run MindAttic.Orchestrator across several machines and to prepare a self-hosted network, MindAttic.Mesh, to replace the third-party one. It lies outside the P2 sample and was not pre-registered. It was closed as not to be done on 15 December, when M.ORCH-T5274 closed the product's open tickets filed before 13 December; leaves already closed stay closed. MindAttic.Mesh was never created (M.ORCH-T3366).

**Table C.4.** The four contracts, all under story M.ORCH-T3312, and the leaves that required them (S7). DNHA-T60, which records them here, is left out.

| Contract | Ticket | Written in MindAttic.Orchestrator | Required by, closed | Required by, not done |
|---|---|---|---|---|
| Node identity | M.ORCH-T3314 | `docs/contracts/NODE_IDENTITY.md` and its schema | none | M.ORCH-T3369, M.ORCH-T3376, M.ORCH-T3392 |
| Repository pushed | M.ORCH-T3315 | `docs/contracts/REPO_PUSHED.md` and its schema | M.ORCH-T3354, M.ORCH-T3356, M.ORCH-T3360; MAT-T572 (MindAttic.Agency) | none |
| Agent launch | M.ORCH-T3316 | `docs/contracts/CLI_LAUNCH.md` | M.ORCH-T3321, M.ORCH-T3345 | none |
| Network seam | M.ORCH-T3317 | `docs/contracts/OVERLAY.md` | M.ORCH-T3386 | M.ORCH-T3376 |

The later implementation of the network seam is M.ORCH-T3706. The membranes over the joints are M.ORCH-T3362 (repository pushed), M.ORCH-T3327 (launch) and M.ORCH-T3393 (network seam and node identity), all closed as not done; M.ORCH-T3347, which covers opening a missing repository and so part of the launch joint, closed.

**Table C.5.** The four concerns of Section 5.7 and the tickets that moved them (S7).

| Concern | From | To | Tickets, all closed |
|---|---|---|---|
| Starting an agent session | MindAttic.Launcher | MindAttic.Orchestrator's host process (TermHost) | M.ORCH-T3321, M.ORCH-T3322, M.ORCH-T3324, M.ORCH-T3325; retired by M.ORCH-T3326 (M.ORCH-T3429 to M.ORCH-T3433) |
| Pulling before a turn | each agent, or a push notice alone | a hook in MindAttic.Agency, registered for every login by MindAttic.Orchestrator | MAT-T572, M.ORCH-T3358 |
| Showing a session's terminal | a control inside the dashboard | the session's own window; the dashboard finds and selects it | decision M.ORCH-T3310; M.ORCH-T3329 to M.ORCH-T3332 |
| Grouping sessions by repository family | state shared by every machine | removed; one level under each user | M.ORCH-T3350, M.ORCH-T3351, M.ORCH-T3352 |

The dashboard of the third row was dropped by M.ORCH-T4931 (13 December 2026). In its successor, M.ORCH-T4962 kept each session under its own host process in a window outside the interface, and M.ORCH-T5103 made a click open a view of the session inside it.

**Table C.6.** Leaves of the mesh epic by wave, as filed (S7). Waves follow the definition of Section 4.1, with requirements on containers expanded to their leaves and only links inside the epic counted.

| Wave | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | All |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Leaves | 16 | 10 | 7 | 10 | 6 | 7 | 4 | 3 | 2 | 2 | 2 | 1 | 2 | 1 | 73 |
| Closed | 15 | 8 | 6 | 8 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 41 |

**How the tree was read.** The tree as filed is every ticket under the epic created by 13:31 UTC on 6 December 2026, the end of the filing pass, with the links between them, all of which date from that pass; one story, M.ORCH-T3210, had been filed the day before and was adopted. Two leaves that were later split (M.ORCH-T3326 and M.ORCH-T3360) count as the leaves they were. The waves are computed for the epic alone by `docs/measures/part2/mesh-epic.py`, because the ticket tool's `order` command ranks repositories, not leaves, and the published waterfall predates the epic. The cross-repository count adds the tickets filed with the epic under other repositories: MAT-T571 and MAT-T572 (MindAttic.Agency) and DNHA-T59 to DNHA-T62 (this manuscript). The two links that order product work are MAT-T572 on M.ORCH-T3315 and M.ORCH-T3358 on MAT-T572.

**Membranes.** On features: M.ORCH-T3410, M.ORCH-T3327, M.ORCH-T3347 (closed), M.ORCH-T3362, M.ORCH-T3383 and M.ORCH-T3393. On the epic: M.ORCH-T3399. Two do not require every sibling: M.ORCH-T3410 leaves out the hosting decision and an optional task, and M.ORCH-T3399 leaves out the documentation feature M.ORCH-T3400.

**The four steps that waited on the Visionary**, with the leaves behind each: M.ORCH-T3365, the build-or-adopt sign-off (25); M.ORCH-T3361, registering a webhook (3); M.ORCH-T3327 (2) and M.ORCH-T3410 (1), the two membrane runs. The epic's membrane stands behind all four.
