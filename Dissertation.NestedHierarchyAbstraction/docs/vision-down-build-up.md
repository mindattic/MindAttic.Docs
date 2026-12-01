# Vision Down, Build Up

**Download:** [PDF](https://raw.githubusercontent.com/mindattic/Dissertation.NestedHierarchyAbstraction/main/exports/Vision%20Down%2C%20Build%20Up.pdf) &middot; [Word](https://raw.githubusercontent.com/mindattic/Dissertation.NestedHierarchyAbstraction/main/exports/Vision%20Down%2C%20Build%20Up.docx)
### Nested-Hierarchy Abstraction, Reverse Traversal and the Human Visionary in LLM-Agent Software Development

_by MindAttic_

## Abstract

Language-model agents can now write, review and ship software across many repositories at once. The person who directs them risks being pulled back to the ground, steering file by file, or losing the thread entirely as plans multiply and drift. This dissertation states and tests a development paradigm meant to keep one human at the source: the owner writes the vision, the specifications, the milestone order and the sign-offs, and agents do everything below. The paradigm has three parts. *Nested-hierarchy abstraction* plans every product as epics (outcomes), features (capabilities), stories (behaviours) and tasks (code), each level as abstract as it can be and never naming the level below. *Reverse traversal* builds bottom-up in parallel waves computed from one dependency graph across every repository. *Single source* derives every repository's plan from a single written vision with one owner per concern. Seven criteria and a verdict rule were committed before any results were written. The test is a single-case study of the MindAttic portfolio (more than 90 active repositories and about 20,000 tickets) over 27 to 30 November 2026, across three re-plans by agent fleets, with an embedded reflexive case: this manuscript, planned as a tree of its own and written chapter by chapter by agents in wave order. **Primary verdict: not viable.** At the first measurement, coverage of the plan by its specifications (93.6 per cent against 95), the acyclicity of the dependency graph (one cycle) and safety (two incidents not yet recovered) fell short. **Secondary verdict: viable with conditions, pending the owner's sign-off.** Every defect was then repaired through the paradigm's own channel on the same day, and a second measurement, reported beside the first and never in its place, met six of the seven criteria; the seventh, the manuscript's own reflexivity, completes only with the owner's sign-off. The paradigm, as first practised, did not meet its own bar; its failures were detectable and repairable from within it. The study is one case, measured by the system it describes, over days rather than the life of the products, and it says so.

**Keywords:** large language models; LLM agents; multi-agent software development; software planning; work breakdown structure; hierarchical decomposition; stepwise refinement; abstraction; dependency graphs; topological scheduling; human-in-the-loop; human-AI collaboration; Conway's law; pre-registration; case study

## Statement on Authorship and Method

This dissertation was written by large language-model agents under the direction of the owner of the MindAttic portfolio, by the method it describes. The owner supplied the question and the vision in one instruction (quoted in Chapter 8, Section 8.2) and holds the final sign-off (ticket DNHA-T29). A coordinating agent wrote the specification, the pre-registered criteria (`docs/PREREGISTRATION.md`), the writing brief and the briefs for each story. Each chapter was then written by a separate agent session as one story ticket, claimed only after the stories it depends on had closed. Chapter 8 records who did what, when, and what the record cannot show, including that every agent worked under the same login and git identity.

The verification rule is that no source is cited as checked unless it was. Every cited work is recorded in the verification ledger (Appendix: Source Verification Ledger) at the level at which it was read: full text, abstract or publisher page, or record located. Claims rest only on what was read at that level, and quotations appear only where the exact text was seen. The ledger pass found six misstatements in the draft chapters; all six were corrected before export and are listed in the ledger's Section Z.

Every number about the portfolio names its source in the ticket database, the git history or the workspace documents, and the raw data are kept in Appendix: Data and in `docs/measures/`.

## Abbreviations

| Abbreviation | Meaning |
|---|---|
| C1–C7 | The seven pre-registered criteria (Chapter 6) |
| DAG | Directed acyclic graph |
| HTN | Hierarchical task network |
| INVEST | Independent, Negotiable, Valuable, Estimable, Small, Testable (story criteria) |
| LLM | Large language model |
| MS-n | A milestone in the ticket database |
| PERT | Program evaluation and review technique |
| SPEC | A repository's `docs/SPEC.md`, the whole product on paper |
| WBS | Work breakdown structure |

## Chapter 1 — Introduction

### 1.1 The problem

At the end of November 2026 one person owned a software portfolio that no one person could build. The MindAttic workspace held, by the count of its own ticket database on 30 November, 20,005 tickets under 107 repository keys, 2,557 of them open, spread across applications, games, mods, libraries, hardware guides, manuscripts and the tooling that runs all of them (`tickets ticket list --json`, run while this chapter was written). Ninety-four of those repositories were active (Chapter 7). The work in them was done almost entirely by language-model agents. The owner started sessions, gave instructions, and read what came back. The agents read the code, filed and closed the tickets, wrote the commits and kept the documentation.

That arrangement had already shown its weakness. Three days before the period this dissertation studies, the owner described it this way: "there are over 100 repos now with no end in sight ... I really don't feel I have any control over the course these apps are taking" (quoted in `docs/portfolio-reset/TRIAGE_BRIEF.md`; Chapter 7, Section 7.1.1). Agents were capable of doing almost any task they were handed. What the portfolio lacked was a way for the owner to say, once, what all of that work was for, and to have every agent's work follow from it. Without that, every session opened its own path. Tickets accumulated that no longer described anything the owner wanted. Automated runners filed the same failure fifty times over. Products each built their own copy of something another repository already owned. Specifications described products that the tickets no longer matched. By the morning of 30 November the owner put it in a sentence: "this is for every project, everything is getting too many different paths and it's not consolidating" (description of ticket MAT-T360).

The difficulty is not new, and it is not specific to language models. Chapter 2 traces it through the waterfall and its critics, the work breakdown structure, stepwise refinement, agile epics and stories, and hierarchical planning in artificial intelligence. Each of these is a way of keeping many hands working toward one end. What is new is the shape of the workforce. A fleet of agents can be started, stopped and multiplied at will. It works in parallel on a shared checkout, forgets everything between sessions except what is written down, and does exactly what its brief says rather than what its author meant. Methods built for teams of people assume continuity, memory and a shared sense of purpose that this workforce does not have. The question is what has to be written down, and in what form, for a fleet like this to stay on one course.

### 1.2 The owner's question

The dissertation answers a question the owner asked directly. The first form of it came on the morning of 30 November, with the instruction to re-judge every ticket and to write each product down whole: "every project should have all its stories written down in waterfall format so the complete product already exists on paper and it's properly allocated to a nested hierarchy of tickets" (MAT-T360). Twenty minutes into that work the owner sharpened it: "the machine can be designed complete from the beginning; you see what's already there, we have full documentation, the correct way forward should be obvious for every project, so let's build a sequential way of finishing and polishing every single ticket" (note on MAT-T360; Chapter 7, Section 7.1.2).

The second form came that afternoon, as the instruction this manuscript itself was written under. It asked for every story to be re-verified "so that each feature is the most abstracted it can be, and each epic has the most abstracted features, and that everything is in line with everything else because they all are being created with a singular vision from the source of the river to the open sea". It asked for the method to be written up as a dissertation, and for that dissertation to be "its own proof for the viability (or non viability) of this new paradigm of development which allows a human being to still participate in the development process as the overarching visionary rather than a boots on the ground developer" (description of MAT-T462; Chapter 8, Section 8.2 gives the full passage and notes that the quotations correct the instruction's typing errors).

Stated as a research question: **can one human, acting only as the visionary, direct a fleet of language-model agents to plan, keep coherent and build a large multi-repository portfolio, if the work is organised as a nested hierarchy of maximally abstract levels flowing from one written vision and built bottom-up in dependency waves?** The pre-registration (`docs/PREREGISTRATION.md`) states the same claim. It also states that "not viable" is a valid and publishable answer.

### 1.3 The paradigm in brief

The paradigm has three parts and one role. Chapters 3 to 5 state each part precisely. Here they are only named.

**Nested-hierarchy abstraction** (Chapter 3). The plan for each product is a tree with four working levels below the product and its milestones. Epics name outcomes, features capabilities, stories behaviours, and tasks the code changed in one agent session. The governing rule is that each level is as abstract as it can be. A level never names what lives below it, so an epic never mentions a file and a feature never names an endpoint. A parent's children together make the parent true, and siblings do not overlap. There are no bucket epics ("misc", "loose ends", "cleanup"). And no product re-implements a concern the platform already owns.

**Reverse traversal** (Chapter 4). Planning runs down the tree and building runs back up it. Only leaves are worked. `requires` links between leaves, inside and across repositories, form one dependency graph for the whole portfolio. Layering that graph gives waves: wave 0 is every leaf with no open prerequisite, and each later wave is every leaf whose prerequisites all sit in earlier waves. Everything in one wave can be worked in parallel, on any login. Closing the last task closes its story, and so on up the tree. The result is the *waterfall*: every open leaf in the portfolio, in the order it can be built.

**Single source** (Chapter 5). Coherence across many repositories comes from one written vision, `docs/ECOSYSTEM.md`, and one owner per concern. Every repository's specification says where it sits in the vision and which platform repositories it relies on. A product that needs a capability the platform owns does not build its own; it files, or waits for, a story in the owning repository and `requires` it. Every ticket traces back to that one source. (The owner's instruction called this part "source to sea"; on the owner's direction the manuscript calls it *single source*, because the earlier phrase echoes a political slogan; DNHA-T32.)

**The human at the source.** The owner writes and changes the vision, chooses the order of milestones, makes the purchases and accounts only a person can make, and gives the sign-offs only a person can give. Everything below the source is agent work. When an agent cannot settle a question from the source, it takes the reading that best fits the vision, records the call for the owner, and keeps going. When work no longer fits the vision, it is closed. The owner's earlier ruling sets the default: "it's better to mark a ticket as won't do than to keep it in and implement a feature that isn't wanted anymore" (MAT-T360).

### 1.4 How the claim was tested

The study is a single-case study with an embedded reflexive case, designed and fixed in advance (Chapter 6). The case is the MindAttic portfolio, its owner and its agent fleet over 27 to 30 November 2026. In that period the portfolio's plan was rebuilt three times: a reset (MAT-T319), a consolidation that wrote every product down whole (MAT-T360), and a single-source pass that re-verified every tree against the abstraction rubric and the written vision (MAT-T462). The reflexive case is this manuscript. It was planned as a tree of its own (epics DNHA-T2 to DNHA-T6), each chapter a story claimed by an agent in the order its `requires` links set, with the owner acting only at the source. Seven criteria were committed before any results chapter was written. They cover coverage of the plan by its specifications (C1), abstraction conformance (C2), an acyclic, fully waved graph (C3), the share of the owner's instructions that are vision-level (C4), the share of agent jobs finished without the owner's hands (C5), the absence of unrecovered damage (C6), and the reflexivity of the manuscript's own making (C7). So was a rule turning them into a verdict. Measures C1 to C3 are computed mechanically from the ticket database, the specifications and the waterfall, by committed scripts. C4 to C6 are coded from the record. C7 is read from this manuscript's own ticket history.

### 1.5 The answer in brief

Chapter 9 gives the answer in two parts, and this chapter states it exactly as Chapter 9 does.

**Primary verdict: not viable.** At the first measurement (DNHA-T24), C1, C3 and C6 were not met. Coverage was 93.6 per cent against a threshold of 95, because specifications had fallen behind tickets filed after they were written. The dependency graph held one cycle that existed only when two levels of links were combined. Two incidents were not yet recovered: work held in old autostash entries from the reset, and a file rewritten with the wrong line endings. By the pre-registered rule the paradigm, as first practised on this portfolio, was not viable. That is the dissertation's primary result, and nothing reported afterwards changes it.

**Secondary verdict: viable with conditions, pending the owner's sign-off.** Every defect the first measurement named was then repaired through the paradigm's own channel: a fix ticket, worked by an agent, within the same day and without the owner's hands (MAT-T478, MAD-T23). A second measurement (DNHA-T31), reported beside the first and never in its place, found C1, C2, C3, C4, C5 and C6 met. By the rule that gives "viable with conditions", the condition being C7, which depends on this manuscript being finished through its own tree. Chapter 9 settles C7 as far as it can be settled before the manuscript is complete. If this chapter, the ledger and the exports close as stories in wave order, and the owner signs off the manuscript, by accepting it or by returning it with vision-level direction that agents then carry out, C7 is met and the secondary verdict becomes "viable". If the owner's return directs the text itself, or the remaining work is done outside the tree, it stays "viable with conditions".

Read together, the two verdicts answer two different questions. Asked whether the paradigm works when first applied, the evidence says it does not. Asked whether its failures can be detected and repaired from within it, the evidence says they can. The pre-registration chose the first as primary, and the manuscript keeps that choice. Chapter 9 adds the necessary caution: a system that measures itself and then repairs what its measure points at will improve on that measure faster than on what the measure does not see.

### 1.6 Contributions

The dissertation makes six contributions.

1. **A statement of the paradigm** precise enough to be checked (Chapters 3 to 5). The statement covers the levels as successive abstraction functions; the structural conditions of covering, disjoint siblings, no buckets and one owner per concern; the tree and the cross-repository `requires` graph as the object being planned; waves as the topological layering of that graph; and the written vision as the root every specification traces to.
2. **A reference implementation of its instruments.** These are a waterfall generator that layers every open leaf in the portfolio into build waves, and a hierarchy lint that scores every open epic and feature against the rubric (`MindAttic.Agency/shared/waterfall/`). Chapter 4 includes a worked failure of the first: 173 reported cycles that did not exist, and the container rule that removed them.
3. **A pre-registered test** of whether a human can stay at the source, with criteria and a verdict rule fixed before the evidence, and a dated note fixing which measurement is primary before any repair (`docs/PREREGISTRATION.md`; Chapter 6).
4. **A case study at portfolio scale.** Three passes over 94 active repositories are measured against those criteria, and every incident is reported, including the ones the paradigm caused (Chapter 7).
5. **A reflexive case.** This manuscript was built by the method it describes, so the record of its own making is part of the evidence. That record reaches a finding the pre-registration did not anticipate: a coordinating layer stands between the owner's words and the agents' briefs, and nothing measured it (Chapter 8).
6. **Eight requirements on practice** that turn each unmet or weakly met part into filed work or a written rule (Chapter 9, Section 9.3). Specifications rendered from the tree (M.TIX-T535). Every ticket seated in the tree when it is filed (M.TIX-T538). Commit hooks that never block a commit holding no code (a rule in the agent standard). Every claim naming its agent (M.TIX-T536, M.TIX-T537). Abstraction judged rather than pattern-matched (MAT-T480). The coordinator audited against the source (MAT-T481). The owner's review of agents' product calls scheduled as visible work (MAT-T482). And, for any repetition of this study, an independent coder for C4. The second and seventh were filed after Chapter 9 was written; they are cited here and in the research notes for this chapter.

### 1.7 Scope and limits, briefly

Chapter 9 sets out the limitations in full. Four shape how everything else should be read. This is one case: one owner, one portfolio, one family of models, four days, so the results are an existence proof or disproof for this configuration, not an estimate for others. The author is the system under study. The agents that wrote this manuscript also did the work it evaluates, and pre-registration, mechanical measures, raw data appendices and a verification ledger limit that conflict without removing it. The period measured the plan, not the products: it showed that the portfolio could be planned and kept coherent this way, not that the plan will be built. And the abstraction measure is coarse. A regular-expression lint can tell an epic that names a file from one that does not, but not a topic from an outcome, so C2's support rests on the record of renames more than on the pre-registered measure.

### 1.8 The chapters

**Chapter 2, Background**, places the paradigm in the work it inherits from. It covers the waterfall and its critics, the work breakdown structure, stepwise refinement and levels of abstraction, agile epics and stories, hierarchical task networks, language-model agents and multi-agent software development, the human's place in automated work, and Conway's law. It ends with the gap this dissertation addresses.

**Chapter 3, The Nested Hierarchy**, states the paradigm's first part formally: the levels, the abstraction rubric, the structural conditions, the `requires` graph as a partial order, what "most abstract" means and how it can be checked, and the model's limits.

**Chapter 4, Reverse Traversal**, states the second: planning down and building up, what a requirement on a container means, the 173 false cycles as a worked failure, waves, asynchronous work inside a wave, the 80,000-token task as the unit at the bottom, roll-up closure, and failure modes.

**Chapter 5, Single Source**, states the third: the written vision, one owner per concern, the credential case as the motivating example, why a product requires rather than re-implements, the human at the source, and the relation to Conway's law and platform teams.

**Chapter 6, Method**, sets out the case-study design, the data sources, the measures for C1 to C7 with the choices fixed before they were computed, the analysis, and the threats to validity.

**Chapter 7, Results**, reports the three passes, measurement 1 and its primary verdict, the repair and measurement 2, every incident in the period, and what the agents decided on their own and what the owner actually did.

**Chapter 8, The Reflexive Case**, reads this manuscript's own making as a case of the paradigm: its source, its tree, the order in which agents wrote and closed its chapters, what changed during the run, who did what, and C7 so far.

**Chapter 9, Discussion, Limitations and Verdict**, weighs each part of the paradigm against the evidence, applies the verdict rule, settles C7 as far as it can be settled, states the conditions as requirements on practice, sets out the limitations, and names the findings that would falsify the paradigm.

Appendix A is the verification ledger, which records how far each cited source was verified. Appendix B holds the raw data behind every measure.

### 1.9 A note on authorship

The owner set the question, approved the method by asking for it, and is the one reader whose sign-off finishes the manuscript. Everything else in the text was written by language-model agents, one chapter per agent, in the order the manuscript's own plan set. Chapter 8 records who did what as far as the record allows, and notes where it does not: every agent ran under one login and one git author, which is why "every claim names its agent" appears among the requirements. The chapter that follows begins where any account of a new method should: with what it inherits.

## Chapter 2 — Background

### 2.1 What this chapter has to establish

The paradigm this dissertation examines makes three claims about how a single person can direct a fleet of language-model agents. The first is that work should be held as a nested hierarchy in which each level is as abstract as it can be: outcomes at the top, then capabilities, then behaviours, then pieces of code. The second is that the hierarchy should be planned from the top down, from one written vision (the "source"), and built from the bottom up, in waves set by explicit dependencies (the "reverse traversal"). The third is that the human's place in such a system is at the source, as the person who holds the vision and gives the sign-offs only a person can give, rather than as a developer working alongside the agents.

None of these ideas is new on its own. Hierarchical decomposition is one of the oldest ideas in software engineering and in artificial intelligence; agile practice has its epics and stories; the waterfall model has been criticised for half a century; and the recent literature on language-model agents is largely a literature about decomposing tasks. The purpose of this chapter is therefore not to claim novelty for the parts. It is to set out what each body of work actually says, so that later chapters can say precisely which of its findings the paradigm inherits, which it changes, and what it adds. Six strands are reviewed: the waterfall model and the work breakdown structure (Section 2.2); stepwise refinement and levels of abstraction (Section 2.3); agile epics, features and stories (Section 2.4); hierarchical task network planning (Section 2.5); language-model agents and multi-agent software development (Section 2.6); and the place of the human in automated systems, together with Conway's law (Sections 2.7 and 2.8). Section 2.9 sets out what the paradigm takes from each strand, and Section 2.10 states the gap.

A word on method. The manuscript follows the rule set out for this series of dissertations: no work is cited as if it had been checked unless it was. Each source below was opened in the research pass of 30 November 2026, and the level at which it was verified (full text, the relevant sections, or only the abstract or publisher page) is recorded in the research notes for this chapter and, in consolidated form, in Appendix 90. Where a claim rests only on an abstract, the text says so or confines itself to what an abstract can establish. Several standard works that would normally be cited here were not read in this pass, and are named as such in Section 2.10 rather than cited.

### 2.2 The waterfall and the work breakdown structure

#### 2.2.1 What Royce wrote

The word "waterfall" is usually attached to a 1970 paper by Winston Royce, "Managing the development of large software systems", and the paper is usually remembered as the origin of a rigid sequence of phases in which requirements are fixed, then design, then code, then test, each completed before the next begins. Read in full, the paper says something more interesting and, for the purposes of this dissertation, more useful (Royce, 1970).

Royce begins from two steps, analysis and coding, which he says are all that is needed "if the effort is sufficiently small and if the final product is to be operated by those who built it". For larger systems he says an implementation plan keyed only to those two steps "is doomed to failure", and he adds requirements, design and testing steps around them. He then draws the familiar cascade of phases, and the iteration he hopes for: each step iterating with "the preceding and succeeding steps but rarely with the more remote steps in the sequence", so that "the change process is scoped down to manageable limits". The sentence that follows the cascade diagram is the one that is usually forgotten: "I believe in this concept, but the implementation described above is risky and invites failure" (Royce, 1970). The reason he gives is that testing, which comes last, is "the first event for which timing, storage, input/output transfers, etc., are experienced as distinguished from analyzed"; when those phenomena fail to meet external constraints, "invariably a major redesign is required", and "the development process has returned to the origin" with up to a hundred-percent overrun.

Royce's remedy is not to abandon the sequence but to add five things to it. First, program design comes first: a preliminary design is made before analysis, "even at the risk of being wrong", and an overview document is written that is "understandable, informative and current", because "at least one person must have a deep understanding of the system which comes partially from having had to write an overview document". Second, the design is documented, and documented heavily: "the first rule of managing software development is ruthless enforcement of documentation requirements", and "during the early phase of software development the documentation is the specification and is the design". Third, the job is done twice, the first version being "the entire process done in miniature" so that questions which are otherwise "matters of judgment" can be "studied with precision". Fourth, testing is planned, controlled and monitored. Fifth, the customer is involved "in a formal way so that he has committed himself at earlier points before final delivery", because "to give the contractor free rein between requirement definition and operation is inviting trouble" (Royce, 1970).

Three features of this reading matter for what follows. The first is that the paper's central object is a document, written before the code, that states the whole system: Royce contrasts the thirty-page specification he would expect to control the procurement of a five-million-dollar hardware device with the far longer one he estimates is needed to control the same value of software. The paradigm studied here makes the same move in a different medium, requiring every repository to carry a complete written specification of the finished product before it is built. The second is that Royce locates the failure of the naive sequence in feedback that arrives too late, from the most remote step to the first, and his remedies are all ways of bringing that feedback forward. The third is that he places one person, the designer who writes the overview, at the point where the whole system is understood, and asks the customer to commit at defined points. The question this dissertation asks of a language-model fleet is a version of Royce's question: where must the human stand, and what must be written down, for a large system to be built without returning to the origin.

#### 2.2.2 The work breakdown structure

A second tradition from large engineering projects organises work not by phase but by product. NASA's handbook on the work breakdown structure (WBS) defines it as "a product-oriented family tree that identifies the hardware, software, services, and all other deliverables required to achieve an end project objective", whose purpose is "to subdivide the project's work content into manageable segments to facilitate planning and control of cost, schedule, and technical content" (NASA, 2021). The handbook says the WBS "identifies the total project work to be performed", including work done by contractors and partners, and its procedure for building one starts at the top: "Create a parent or end product at the top of your list", then "subordinate major groupings", then "smaller groupings that have natural dividing points", and finally a translation of the functional groupings into a product structure (NASA, 2021, pp. 29–30). Among its examples are two that it lists, in its table of contents, as unsuitable: a "non-product, phase-oriented WBS" and a "functional/organizational oriented WBS" (NASA, 2021, list of figures).

Two properties of the WBS carry over directly into the rubric of Chapter 3. The first is coverage: the tree is meant to contain all of the work, so that finishing every leaf finishes the product. The second is orientation: the levels are organised around the product and its parts, not around the phases of the process or the departments of the organisation. A hierarchy whose top level is "design, build, test" is, in the handbook's terms, unsuitable, because its parts do not correspond to anything delivered. The paradigm's insistence that an epic name an outcome and not an activity, and its prohibition of "bucket" epics such as "cleanup" or "loose ends", are the same judgement applied to a backlog.

### 2.3 Stepwise refinement and levels of abstraction

#### 2.3.1 Wirth: programming as a sequence of design decisions

Wirth's 1971 paper "Program development by stepwise refinement" describes programming as "a sequence of design decisions concerning the decomposition of tasks into subtasks and of data into data structures" (Wirth, 1971, p. 221). The program is "gradually developed in a sequence of refinement steps. In each step, one or several instructions of the given program are decomposed into more detailed instructions." The decomposition "terminates when all instructions are expressed in terms of an underlying computer or programming language", and "every refinement step implies some design decisions. It is important that these decision[s] be made explicit, and that the programmer be aware of the underlying criteria and of the existence of alternative solutions" (Wirth, 1971, p. 221).

The paradigm under study generalises this from the statements of one program to the work items of a portfolio. An epic is refined into features, a feature into stories, a story into tasks, and the refinement stops when each task is expressed in terms of the underlying "machine", which here is one agent session that can complete it in a single commit. Wirth's two conditions survive the generalisation. The refinement terminates at a level fixed by the executing machine, and each step embodies a design decision that should be explicit. In the paradigm, the explicit record of each decision is the specification document and its change log, and the "machine" whose facilities bound the refinement is an agent with a token budget.

#### 2.3.2 Dijkstra: levels that hide what lies below

Dijkstra's account of the THE multiprogramming system describes a system that "admits a strict hierarchical structure" (Dijkstra, 1968). At level 0 sits processor allocation; at level 1 the segment controller; at level 2 the message interpreter; at level 3 the buffering of input and output; at level 4 the user programs; and at level 5 the operator. Each level achieves an abstraction that every level above it relies on. Above level 0, "the number of processors actually shared is no longer relevant"; above level 1, "the actual storage pages hav[e] lost their identity, having disappeared from the picture"; above level 2, "it is as if each process had its private conversational console". The placement of each component is argued from what it needs: the message interpreter sits above the segment controller because its vocabulary is stored in segments.

Two parts of Dijkstra's account bear on this dissertation. The first is the principle that a level should not mention what lies below it: storage pages "disappear from the picture" above level 1. The abstraction rubric of Chapter 3 states the same condition for planning artefacts, requiring that a feature never name the files or classes its tasks will touch. The second is the way the system was verified. "Starting at level 0 the system has been tested, each time adding (a portion of) the next level only after the previous level has been thoroughly tested", and the hierarchy is what made this feasible: had the levels not been separated, "the number of 'relevant states' would have exploded to such a height that exhaustive testing would have been an illusion" (Dijkstra, 1968). The paradigm's reverse traversal, in which leaves are built and closed first and each container closes only when its last child does, is the same discipline applied to construction rather than testing. Dijkstra draws the general lesson in his conclusions. A general-purpose mechanism cannot be tested on all possible cases, only on "a set of relevant test cases", and what is relevant "cannot be decided as long as one regards the mechanism as a black box". It therefore "seems the designer's responsibility to construct his mechanism in such a way — i.e. so highly structured — that at each stage of the testing procedure the number of relevant test cases is so small that he can try them all and that what is being tested is so perspicuous that it is clear that he has not overlooked a situation" (Dijkstra, 1968). The analogue for a hierarchy of work is a structure in which each container can be judged complete by inspecting a small number of children, each of which is itself small enough to be judged. That is what the paradigm's size bounds (two to six features per epic, one to six stories per feature) are meant to secure.

Two other remarks in the paper anticipate concerns of this dissertation. Among the three guiding principles the Eindhoven group set itself, the first was to "hold out against all pressure to incorporate such system expansions that would only result into a purely quantitative increase of the total amount of work to be done". The paradigm's preference for closing a ticket as "won't do" over building a feature no longer wanted, and its requirement that every new idea enter the written specification before it enters the queue, are versions of the same defence against scope that grows without anyone deciding it should. Dijkstra also records that "reprogramming on account of a change of specifications has been rare, a circumstance that must have contributed greatly to the feasibility" of the method. A stable specification, in other words, was a precondition of the bottom-up discipline working. The paradigm's equivalent precondition is a vision document that changes rarely and deliberately, and Chapter 7 reports how often the specifications in the case study had to change.

Dijkstra's paper also describes the co-operating processes as a "harmonious society" whose co-operation "can be established by discrete reasoning" independently of how many processors carry it out. That is an unusually close precedent for the claim, examined in Chapter 4, that an explicit dependency structure lets an arbitrary number of agents build in parallel without changing what is built.

#### 2.3.3 Parnas: decomposition by hidden decisions

Parnas's 1972 paper is about the criteria for dividing a system into modules, and its conclusion cuts against a naive reading of stepwise refinement. Comparing two decompositions of the same small system, he concludes that "it is almost always incorrect to begin the decomposition of a system into modules on the basis of a flowchart", that is, on the steps of the processing. "We propose instead that one begins with a list of difficult design decisions or design decisions which are likely to change. Each module is then designed to hide such a decision from the others" (Parnas, 1972). The second decomposition, built on "information hiding", produces modules that "no longer correspond to steps in the processing". Parnas also notes that the information-hiding decomposition admits a hierarchy "in the sense illustrated by Dijkstra", with each module placed on the level above the modules it requires (Parnas, 1972).

For a hierarchy of work, Parnas supplies the criterion for drawing boundaries. A feature boundary drawn around a phase ("write the code", "write the tests", "write the docs") is a flowchart decomposition; a boundary drawn around a capability that could change independently is an information-hiding decomposition. The paradigm's rule that there is "one owner per concern", under which a product never re-implements credentials, language-model access, logging or deployment and instead depends on the repository that owns that concern, is Parnas's criterion applied across repositories: each platform repository hides one family of design decisions from every product that uses it.

### 2.4 Agile epics, features and stories

The agile movement is usually presented as a rejection of the waterfall, and in its principles it rejects heavy up-front documentation in favour of "working software" as "the primary measure of progress", and it holds that "Simplicity--the art of maximizing the amount of work not done--is essential" (Beck et al., 2001). Its practices nonetheless contain a hierarchy of work items that is close to the one examined here.

The user story is the base unit. A common template, in the wording of Mountain Goat Software's guidance, is "As a [type of user], I [need/want/am required] to [do something], so that [reason or benefit]", a sentence that is "a reminder to have a conversation"; an epic "is a large story", useful "when the team wants to remember an important capability before knowing all the details"; "as the epic gets closer to development, it should be split into smaller stories the team can finish" (Mountain Goat Software, n.d.). The same guidance warns that technical work such as "Create payment-token database table" is "probably a task", and that not everything should be forced into story form. Wake's INVEST acronym gives the qualities of a good story: independent, negotiable, valuable, estimable, small and testable. Independence means the stories should "not overlap in concept", and ideally can be scheduled "in any order"; Wake concedes that "we can't always achieve this" (Wake, 2003).

The Scrum Guide places the content of this hierarchy in the hands of one accountable person. The Product Owner "is accountable for maximizing the value of the product", which "includes: Developing and explicitly communicating the Product Goal; Creating and clearly communicating Product Backlog items; Ordering Product Backlog items; and, Ensuring that the Product Backlog is transparent, visible and understood". The Product Goal "is the long-term objective for the Scrum Team. They must fulfill (or abandon) one objective before taking on the next" (Schwaber & Sutherland, 2020).

Three observations connect this practice to the paradigm. The first is that the agile hierarchy is defined largely by size: an epic is a large story, and a story is split when it is too big. The paradigm instead defines each level by the kind of thing it names (an outcome, a capability, a behaviour, a code change), which is closer to Dijkstra's levels than to a size scale. The second is that INVEST's "independent" and the paradigm's "disjoint siblings" are the same requirement, and Wake's concession that independence cannot always be achieved is answered in the paradigm by making the residual dependencies explicit as links, so that a scheduler can order them. The third is that the Product Owner's accountabilities, stating the goal and ordering the backlog while others do the work, are almost exactly the role the paradigm assigns to the human visionary. The difference is in who the "others" are, and in how much must therefore be written down. A human development team can carry the conversation that a story card is a reminder of. A fleet of agents that start each session without memory cannot, so the conversation has to live in the written specification. That is one place where the paradigm sides with Royce against the agile preference for conversation over documents.

### 2.5 Hierarchical planning in artificial intelligence

Planning research reached hierarchical decomposition independently of software engineering. Sacerdoti's procedural net, presented at IJCAI in 1975, represents "a plan as a partial ordering of actions with respect to time"; by "avoiding premature commitments to a particular order for achieving subgoals", a problem solver "can deal easily and directly with problems that are otherwise very difficult to solve" (Sacerdoti, 1975, abstract). The abstract's point, that plans are executed one step at a time but need not be represented as linear sequences, is the planning-theoretic form of the paradigm's distinction between the tree (what must be done) and the waves (an order in which it can be done, with everything not ordered left free to run in parallel).

Hierarchical task network (HTN) planning formalised the approach. In Erol, Hendler and Nau's formulation, a planning problem includes primitive tasks, whose effects are given by operators, and non-primitive tasks, for which "methods" give ways of decomposing them: "each method is a pair $m = (t, d)$, where $t$ is a task and $d$ is a task network. It says one way to achieve $t$ is to perform the tasks specified in the network $d$", subject to constraints on ordering and variable bindings (Erol, Hendler & Nau, 1994). Planning proceeds by repeatedly replacing non-primitive tasks with the networks their methods give until only primitive tasks remain. The authors note that "compound tasks provide an abstract representation for sets of primitive task networks, similar to the way non-terminal symbols provide an abstract representation for sets of strings in context-free grammars".

Their complexity results matter for this dissertation. HTN planning is more expressive than planning with STRIPS-style operators, and it is undecidable "even if no variables are allowed, as long as there is the possibility that a task network can contain two non-primitive tasks without specifying the order in which they must be performed". The conclusion is direct: "handling interactions among non-primitive tasks is the most difficult part of HTN planning. In particular, if subtasks in the expansions for different tasks can be interleaved, then planning is undecidable" (Erol, Hendler & Nau, 1994). A backlog is not an HTN planning problem, and nothing in this dissertation depends on that formal result applying to it. The result does give a precise reason why the paradigm's rubric treats overlap between sibling features as a defect rather than a matter of taste. When the expansions of two containers share or interleave subtasks, the structure loses the property that makes it tractable. The rubric's remedy, assigning shared work to one owner and expressing the other's need as an explicit dependency, restores a structure in which interactions between containers are confined to stated links.

### 2.6 Language-model agents and multi-agent software development

#### 2.6.1 Agents that plan and act

The current generation of language-model agents rests on a small number of ideas. ReAct interleaves "reasoning traces and task-specific actions", so that "reasoning traces help the model induce, track, and update action plans as well as handle exceptions, while actions allow it to interface with and gather additional information from external sources" (Yao et al., 2023, abstract). Plan-and-Solve prompting addresses "missing-step errors" in zero-shot reasoning by "first, devising a plan to divide the entire task into smaller subtasks, and then carrying out the subtasks according to the plan" (Wang et al., 2023, abstract). HuggingGPT uses a language model as "a controller" that conducts "task planning when receiving a user request", selects models for each subtask, executes them and summarises the results (Shen et al., 2023, abstract). In each case decomposition happens inside a single episode: the plan is generated for the task at hand, used, and discarded.

#### 2.6.2 Agent teams that develop software

Two systems apply multi-agent decomposition to software development explicitly. MetaGPT "encodes Standardized Operating Procedures (SOPs) into prompt sequences", assigning "diverse roles to various agents" in "an assembly line paradigm", "breaking down complex tasks into subtasks involving many agents working together"; it motivates this by the "logic inconsistencies due to cascading hallucinations caused by naively chaining LLMs" (Hong et al., 2024, abstract). ChatDev is more explicit still about its lineage. Its authors write that "ChatDev thus adopts the core principles of the waterfall model, using a chat chain … with sequential phases …, each comprising sequential subtasks", segmenting development into "three sequential phases: design, coding, and testing", with coding divided into writing and completion and testing into code review and system testing; in each subtask two agents take the roles of instructor and assistant (Qian et al., 2024, Section 3.1). AutoGen provides a general framework in which "multiple agents … can converse with each other to accomplish tasks", in modes that combine "LLMs, human inputs, and tools" (Wu et al., 2023, abstract).

These systems demonstrate that language-model agents can be organised into roles and phases, and that doing so reduces the incoherence of naive chaining. They also share a set of boundaries that define the territory this dissertation explores. Each organises a single development run toward a single requested program. Each decomposes by phase or role, which is the decomposition NASA's handbook calls unsuitable for a work breakdown and Parnas argued against for modules, rather than by product capability. And in each the decomposition is created and consumed within the run, rather than persisting as a maintained structure that a human edits over months and that many independent runs draw work from.

#### 2.6.3 Agents on real repositories

SWE-bench moved evaluation from generated toy programs to "2,294 software engineering problems drawn from real GitHub issues and corresponding pull requests across 12 popular Python repositories", where resolving an issue "frequently requires understanding and coordinating changes across multiple functions, classes, and even files simultaneously"; at publication the best model resolved 1.96% of the issues when it had to find the relevant files itself (Jimenez et al., 2024). SWE-agent showed that the interface given to the agent matters, with "a custom agent-computer interface" raising the resolution rate on SWE-bench to 12.5% (Yang et al., 2024, abstract). A systematic review of 395 papers on language models in software engineering up to January 2024 catalogues the tasks to which models had been applied and the methods used to evaluate them (Hou et al., 2024, abstract).

This line of work treats the unit of agent work as one issue in one repository. The paradigm studied here takes that unit for granted, since its leaf task is roughly an issue-sized change landed as one commit, and asks a different question: how a very large number of such units, across many repositories, are to be generated, kept coherent with one another and with a single vision, and ordered so that they can be worked asynchronously. Neither SWE-bench nor the multi-agent frameworks above addresses where the issues come from or what keeps a portfolio of them consistent.

### 2.7 The human's place

Royce's fifth step, involving the customer formally at defined points, and the Scrum Product Owner's accountability for the goal and the ordering of the backlog, are two answers to the question of where a non-developer belongs in development. The literature on human-centred artificial intelligence offers a third framing. Shneiderman argues that "well-designed technologies that offer high levels of human control and high levels of computer automation can increase human performance", and his framework aims to clarify "how to (1) design for high levels of human control and high levels of computer automation", "(2) understand the situations in which full human control or full computer control are necessary, and (3) avoid the dangers of excessive human control or excessive computer control" (Shneiderman, 2020, abstract). The central move is to treat control and automation as two dimensions rather than opposite ends of one scale.

The paradigm can be read as a specific proposal about where on those two dimensions a software studio should sit. Automation is high at every level below the source: agents decompose, plan, write, verify and close the work. Control is concentrated at the source rather than spread through the work: the human writes and revises the vision and the specifications, orders the milestones, and gives the sign-offs, purchases and account actions that only a person can. Whether that concentration still amounts to high control, or whether it merely relocates the human to a position from which drift below goes unseen, is the empirical question that criterion C4 of the pre-registration (Chapter 6) is designed to test.

### 2.8 Conway's law

Conway's 1968 paper gives the strand of this literature with the strongest claim about structure. "The basic thesis of this article is that organizations which design systems (in the broad sense used here) are constrained to produce designs which are copies of the communication structures of these organizations" (Conway, 1968). He describes the relationship as a homomorphism, "from the linear graph of a system to the linear graph of its design organization", and draws a management criterion from it: "a design effort should be organized according to the need for communication". He adds that because "the design which occurs first is almost never the best possible, the prevailing system concept may need to change", so that "flexibility of organization is important to effective design".

For an organisation made of agents the thesis can be read in either direction. If agents communicate only through the ticket tree and the written specifications, Conway's law predicts that the system they build will mirror that tree, so the structure of the tree is a design decision about the product, not merely a scheduling aid. This is the strongest argument for the paradigm's insistence that the hierarchy be organised around outcomes and capabilities, and that every platform concern have exactly one owning repository. A tree organised around phases or around whichever agent happened to file a ticket would, on Conway's thesis, produce a system organised the same way. Conway's remark about flexibility also bears on the paradigm. An agent organisation can be restructured far more cheaply than a human one, so the cost that made his recommendation hard to follow in 1968 is much lower here. That cheapness has a corresponding risk: an agent organisation can also drift into a new structure without anyone deciding that it should.

### 2.9 What the paradigm inherits

Table 2.1 sets the strands side by side. Its purpose is to make the later chapters' borrowings traceable: each element of the paradigm in the right-hand column is stated formally in Chapters 3 to 5, and each is meant to be recognisable as a descendant of the idea in the middle column, not an invention.

| Strand | Idea taken from the source | Element of the paradigm |
|---|---|---|
| Royce (1970) | The whole system written down before it is built; one person who understands the whole; the customer committed at defined points | Every repository's complete written specification; the owner at the source, giving sign-offs at milestones |
| NASA (2021) | A product-oriented tree that holds all of the work; phase-oriented trees are unsuitable | Coverage of each parent by its children; epics named for outcomes, not activities; no bucket epics |
| Wirth (1971) | Refinement in steps, each an explicit design decision, ending at the facilities of the machine | Epic to feature to story to task, ending at a change one agent session can land in one commit; the specification's change log as the record of decisions |
| Dijkstra (1968) | Levels that hide what lies below; verification from level 0 upward; resistance to merely quantitative expansion | A level never names what lies below it; reverse traversal from leaf tasks upward; won't-do as the default for unwanted work |
| Parnas (1972) | Boundaries drawn around hidden design decisions, not processing steps | One owner per platform concern; features as capabilities that change independently |
| Agile practice (Beck et al., 2001; Wake, 2003; Schwaber & Sutherland, 2020; Mountain Goat Software, n.d.) | The story as a user-visible behaviour; independent stories; one accountable owner of the goal and its ordering | Stories with acceptance lines; disjoint siblings with residual dependencies made explicit; the visionary's role |
| HTN planning (Sacerdoti, 1975; Erol, Hendler & Nau, 1994) | Plans as partial orders; decomposition by methods; interactions between non-primitive tasks as the source of difficulty | The tree as what must be done and the waves as one admissible order; overlap between containers treated as a defect |
| Agent literature (Section 2.6) | Agents that plan and act; roles and phases for development; issue-sized units of agent work | Leaf tasks sized to one agent session; but decomposition by product, persisting across runs and repositories |
| Shneiderman (2020) | Human control and automation as two dimensions, not one | High automation below the source, human control concentrated at it |
| Conway (1968) | Systems mirror the communication structure of the organisation that builds them | The tree's structure treated as a design decision about the product; one written vision shared by every agent |

The table also shows where the paradigm departs from its sources. It departs from the agile strand in requiring the conversation behind each story to be written down, because the "team" does not remember. It departs from ChatDev and MetaGPT in decomposing by product rather than by phase or role. And it departs from Royce in one important respect. Royce's specification was written by people for people, at a cost large enough that he had to argue for it. Here the specification is written largely by the agents themselves, from the owner's vision and the existing code, at a cost low enough that the whole product can be put on paper at the outset. Whether that changes the economics that made the naive waterfall fail is one of the questions the case study is meant to inform.

### 2.10 The gap

The literature reviewed above supplies most of the parts of the paradigm. The waterfall, read as Royce wrote it, supplies the written specification of the whole system before construction, and the placing of one person where the whole is understood. The work breakdown structure supplies coverage and product orientation. Wirth supplies refinement down to the facilities of the executing machine, with explicit design decisions at each step; Dijkstra supplies levels that hide what is below them and verification from the bottom up; Parnas supplies the criterion for drawing boundaries. Agile practice supplies the story as a unit of user-visible behaviour, the requirement that siblings be independent, and a role, the Product Owner, very like the visionary. Hierarchical planning supplies a formal account of decomposition and of why interactions between parts are where the difficulty lies. The agent literature shows that language-model agents can be organised into roles and phases and can resolve real issues in real repositories. The human-centred literature frames the human's position as a choice on two dimensions, and Conway explains why the structure of the work becomes the structure of the product.

What is missing is the combination of these parts in the setting that language-model fleets have recently made possible: one person directing many agents across many long-lived products. Four specific gaps follow.

First, the multi-agent development frameworks decompose a single run of a single program by phase or role. None, among those reviewed, keeps a persistent product-oriented hierarchy across many repositories that independent agent sessions draw work from over time, nor states what keeps such a hierarchy coherent.

Second, the hierarchies of agile practice are defined largely by size, and the abstraction properties that Dijkstra and Parnas state for code have not, in the sources reviewed, been stated as checkable rules for planning artefacts. That would mean what each level may and may not name, when siblings overlap, and when a container is a mere bucket. Chapter 3 states them.

Third, the bottom-up discipline that Dijkstra used for verification has not been examined, in these sources, as a construction schedule for an agent fleet: a cross-repository dependency graph layered into waves that can run in parallel, with containers closing as their last child closes. Chapter 4 describes it.

Fourth, the position of the human in such a system has been argued for (by Royce, by the Scrum Guide and by Shneiderman) but not measured. No study among those reviewed sets out, in advance, criteria by which a "human as visionary" arrangement could be judged to have worked or failed, and then applies them. Chapters 6 to 9 do so on one portfolio and on the making of this manuscript.

This review is limited in ways that later chapters must respect. Several works that a fuller review would include were not read in this pass and are therefore not cited: the Project Management Institute's practice standard for work breakdown structures; book-length treatments of user stories, including Cohn's; Brooks's essays on software project management, beyond the two cited at their recorded levels in Chapters 4 and 5; the requirements-engineering literature on goal models; and the large and fast-moving literature on agent evaluation published since the systematic review cited above. Each of these may qualify the gaps stated here. The claim of this section is accordingly limited to the sources listed in Appendix 90: among them, the combination described above has not been stated or tested.

## Chapter 3 — The Nested Hierarchy

### 3.1 What is being planned

The paradigm this dissertation examines makes one claim about structure before it makes any claim about people or agents: that the whole of a body of software work can be written down, before it is built, as a nested hierarchy of descriptions, each level more abstract than the one beneath it, and that the quality of that hierarchy decides whether a fleet of agents can build it without a human standing over each step. This chapter states the hierarchy precisely enough to be checked. Chapter 4 adds the ordering in which it is built; Chapter 5 adds the single written vision from which it flows and the rule that each shared concern has one owner.

The object being planned is not a document and not a program. It is a set of work items, each recorded as a ticket, together with two relations among them. Let $T$ be the set of tickets in a portfolio at a given moment. Three functions and two relations describe it.

**Level.** Every ticket carries exactly one level, $\lambda(t) \in L$, where $L$ is the ordered set

$$
L = \{\textit{vision} \succ \textit{product} \succ \textit{milestone} \succ \textit{epic} \succ \textit{feature} \succ \textit{story} \succ \textit{task}\}.
$$

The first three levels are not tickets in the MindAttic implementation. The vision is a single page, `docs/ECOSYSTEM.md`; a product is a repository with its specification, `docs/SPEC.md`; a milestone is a separate record that epics join. They are included in $L$ because the conditions below apply to them in the same way, and because the claim of the paradigm is that the chain from vision to task is unbroken.

**Parent.** Every ticket below the top of its tree has exactly one parent, $\pi(t)$, with $\lambda(\pi(t)) \succ \lambda(t)$. In the ticket database this is the `part-of` link. A level may be skipped where nothing would sit in it: the standard allows a feature with a single behaviour to hold its task directly, so the inequality is strict but not necessarily adjacent. The parent relation makes $T$ a forest; adding the milestone, product and vision above the epics makes it a single tree whose root is the vision.

**Status.** Every ticket is open, closed or closed as wont-do. A closed ticket is evidence that something was built; a wont-do ticket is a recorded decision that it will not be.

**Requires.** Independently of the tree, a ticket may require another: $t \rightarrow u$ means $t$ cannot be worked until $u$ is closed. The relation may cross trees, products and levels. Chapter 4 treats it at length. Here it matters because the conditions of Section 3.4 constrain it.

**Owns.** Finally, a partial function $\omega$ assigns concerns to products: credentials to the vault, language-model calls to the panel library, the plan to the ticket system, and so on (Chapter 5 lists the table). A ticket that implements a concern lives in the tree of the product that owns it.

The rest of this chapter asks what makes such a structure good. The answer given by the paradigm is a set of conditions on $\lambda$, $\pi$, $\rightarrow$ and $\omega$, collected under the heading of *abstraction*. The conditions are not new one by one; most have ancestors in the literature on program and system structure from 1968 to 1994 that Section 3.6 examines. What is new is applying all of them at once to a plan, not a program, that will be executed by many language-model agents in parallel, and checking them mechanically across a whole portfolio.

### 3.2 Levels as abstraction functions

#### 3.2.1 Each level answers a different question

The levels are not sizes. An epic is not a large feature and a task is not a small story. Each level answers a different question about the same body of work:

| Level | Question it answers | Its vocabulary |
|---|---|---|
| Vision | What is the studio for? | Purposes, concerns, products |
| Product | What finished thing serves that purpose? | The product's users and the problem it solves |
| Milestone | Where is a sensible place to stop and ship? | Releases and their acceptance checks |
| Epic | What outcome does the product deliver? | Outcomes a user would recognise |
| Feature | What capability makes that outcome true? | Capabilities |
| Story | What behaviour does someone see? | Roles, actions, observable results |
| Task | What code changes, in one session? | Files, classes, functions, commands |

The vocabulary column is the heart of the rubric. Each level has words of its own, and the words of a lower level are not available to a higher one. A task may say "add a `Probe` method to `KeyTester.cs`"; a story may not, because a story describes what someone sees, and nobody sees a file. A feature may say "check and diagnose every key"; an epic may not mention checking, because checking is how the outcome is reached, and the epic names the outcome: "Vault owns every credential".

This can be stated as a condition on names. Let $V_\ell$ be the vocabulary proper to level $\ell$, and let $V_{\prec \ell} = \bigcup_{m \prec \ell} V_m$ be everything below it. The **vocabulary condition** is:

$$
\forall t \in T: \quad \mathrm{words}(\mathrm{name}(t)) \cap \big(V_{\prec \lambda(t)} \setminus V_{\lambda(t)}\big) = \varnothing.
$$

A level never names what lives below it. The condition is stated for the name and not the whole description, because a ticket's longer description may legitimately point downward ("this feature is delivered by changes to the resolver") as a note to whoever works it. The name is what the rest of the hierarchy reads.

#### 3.2.2 Abstraction as the loss of identity

The vocabulary condition is a restatement, for plans, of an idea Dijkstra expressed for systems. Describing the layered multiprogramming system built at Eindhoven, he wrote of the lowest level that "our first abstraction has been achieved, above level 0 the number of processors actually shared is no longer relevant", and of the levels above it that "the actual processors having lost their identity, having disappeared from the picture" (Dijkstra, 1968). Each higher level of the system made one more thing disappear: storage pages above level 1, the physical console above level 2, the actual peripherals above level 3. A level was defined by what it no longer had to mention.

A level of the plan is defined the same way. Above the task level, files and classes have lost their identity. Above the story level, individual behaviours have merged into capabilities. Above the feature level, capabilities have merged into outcomes. An epic in which a file name appears has failed to make the file disappear, and so has failed to be an epic; it is a task, or a story, with an epic's label.

Dijkstra's account also explains why the condition is worth enforcing. The value of the levels, he reported, was that each could be reasoned about and tested without the details below it: when testing the segment controller, the clock interrupt was "so immaterial that one of the testers indeed forgot its existence", and without the separation "the number of 'relevant states' would have exploded to such a height that exhaustive testing would have been an illusion" (Dijkstra, 1968). The analogue for a plan is that an epic can be judged complete, or compared with the vision, or re-ordered against another epic, without reading the tasks beneath it. An epic that mentions its tasks forces the reader down a level to understand it, and the hierarchy stops paying for itself.

#### 3.2.3 Refinement as a sequence of decisions

The levels are produced by refinement, read from the top. Wirth described program construction as "a sequence of refinement steps. In each step a given task is broken up into a number of subtasks" (Wirth, 1971, p. 226), and gave the guideline that refinement should "decompose decisions as much as possible, to untangle aspects which are only seemingly interdependent, and to defer those decisions which concern details of representation as long as possible" (p. 221). Two features of his account carry over directly.

First, each refinement step "implies a number of design decisions based upon a set of design criteria" (Wirth, 1971, p. 226). A level of the plan is the record of the decisions made at that step and no others. The epic "Vault owns every credential" records the decision that credentials are a single concern with one owner. The features beneath it record the decision about which capabilities that requires: a catalogue of providers, a way to check and diagnose a key, a dashboard, and the removal of every other key source. Which file the probe lives in is a decision Wirth would defer, and the vocabulary condition defers it to the task level, where it belongs.

Second, Wirth observed that the alternatives considered during refinement form a tree: "The possible solutions to a given problem emerge as the leaves of a tree, each node representing a point of deliberation and decision. Subtrees may be considered as *families of solutions* with certain common characteristics and structures" (Wirth, 1971, p. 221). In a plan the tree that is kept is the chosen branch at each node, and the wont-do tickets are the record of branches deliberately not taken. Keeping them closed but present is what lets a later reader see that an alternative was considered, which is the condition Wirth set for teaching the method: students "must be taught to revoke earlier decisions, and to back up, if necessary even to the top" (p. 227).

#### 3.2.4 Abstraction functions

The levels can now be described as functions. For each adjacent pair of levels $\ell \succ m$ there is an abstraction function

$$
\alpha_{m \to \ell} : \mathcal{P}(T_m) \rightarrow T_\ell,
$$

which takes a set of items at the lower level and gives the single item at the upper level whose completion they jointly accomplish. Planning applies the inverse relation from the top: it chooses, for each item, a set of children. Building applies $\alpha$ from the bottom: as each set of children closes, it rolls up into its parent, which closes in turn (Chapter 4). The paradigm asks that $\alpha$ be well defined at every level, which is to say that the children of each item really do add up to it and to nothing else. That is the subject of the next section.

### 3.3 The structural conditions

The vocabulary condition concerns single items. Four further conditions concern an item and its children, or items across trees.

#### 3.3.1 Covers

**Covers.** For every ticket $p$ with children $C(p) = \{t : \pi(t) = p\}$,

$$
\Big(\bigwedge_{t \in C(p)} \mathrm{done}(t)\Big) \Rightarrow \mathrm{done}(p).
$$

Finishing every child makes the parent true. Nothing the parent promises is missing a child. This is the condition that allows the roll-up of Chapter 4 to be automatic: when the last task of a story closes, the story closes, without anyone checking that the story's promise was kept, because covering guaranteed it when the children were chosen.

The work breakdown structures of large engineering programmes rest on the same requirement. NASA's handbook describes a work breakdown structure as "a product-oriented family tree that identifies the hardware, software, services, and all other deliverables required to achieve an end project objective", and states that it "defines all work to be performed for project completion" (NASA, 2021, pp. 9, 17). It adds that the structure "must also reflect all the effort that is in the approved scope of work", which is why elements for project management and assurance appear in it even though they are not products (p. 20). The plan needs the same discipline for the same reason: work that has no place in the tree is work nobody is accountable for, and in an agent-driven system, work nobody is accountable for is either never done or done by an agent that was not asked to.

A closer formal analogue comes from planning in artificial intelligence. In hierarchical task network planning, a compound task is achieved by a method that replaces it with a network of subtasks, and the soundness rule is that "if $d'$ is a reduction of $d$, then any plan that achieves $d'$ also achieves $d$" (Erol, Hendler & Nau, 1994, p. 1126). Covering is that rule imposed by hand on a human-readable plan: the children of an item are a reduction of it, and achieving them achieves it.

Covering cannot be checked mechanically in general, because whether a set of stories "makes a feature true" depends on what the feature means. Section 3.5 returns to what can be checked.

#### 3.3.2 Disjoint siblings

**Disjoint.** For siblings $t \neq u$ with $\pi(t) = \pi(u)$, the work of $t$ and the work of $u$ do not overlap. If two features both need a piece of work, it belongs to one of them, and the other requires it:

$$
\mathrm{overlap}(t, u) \Rightarrow \exists\, w \in C(t) \cup C(u) : \; (t \rightarrow w) \lor (u \rightarrow w).
$$

Overlap between siblings is the main source of duplicated work when agents build in parallel. Two agents, each given one of two overlapping features, will each build the shared part. The consolidation passes recorded in Chapter 7 found the symptom at scale: fifty-three tickets in one product that were the same test failure filed separately, and two products each holding its own client for the same set of language-model providers. Disjointness is what makes it safe to hand siblings to different agents at the same time.

Taken together, covers and disjoint require the children of an item to be a partition of its work: collectively exhaustive and mutually exclusive.

#### 3.3.3 No buckets

**No buckets.** No epic or feature is named for a kind of activity rather than for an outcome or capability: "loose ends", "cleanup", "hygiene", "known bug fixes", "miscellaneous". The single exception in the rubric is a milestone's closing *polish-and-release* feature, whose stories are themselves named for outcomes (the documents describe the release; the owner has signed it off).

A bucket violates the vocabulary condition in a particular way. Its name is drawn from no level's vocabulary at all; it describes the planner's convenience. Its children have nothing in common except that they did not fit elsewhere, so covering is vacuous (the bucket is "done" when its arbitrary contents are done) and disjointness is unenforceable (anything can be moved into it). In practice a bucket is where work goes to escape the hierarchy.

NASA's guidance makes the same point about work breakdown structures in its own terms: elements "should be predominantly product oriented. For example, Design, Engineering, Manufacturing, Phase A, Pipe Fitters, and Direct Labor are not products and typically should not be used for WBS element sub-divisions", because they are "functions and/or organizations" or skill types (NASA, 2021, p. 38). A work breakdown structure "is a product-oriented structure, not an organizational structure" (p. 17). Replace "product" with "outcome" and the rule for epics is the same: an epic is a thing the product delivers, not a kind of work the developers do.

#### 3.3.4 One owner per concern

**One owner.** For every concern $c$ in the domain of $\omega$, every ticket that implements $c$ lies in the tree of $\omega(c)$. A ticket in another product that needs $c$ does not implement it; it requires a ticket in the owner's tree:

$$
\mathrm{implements}(t, c) \Rightarrow \mathrm{product}(t) = \omega(c), \qquad \mathrm{needs}(t, c) \land \mathrm{product}(t) \neq \omega(c) \Rightarrow \exists u \in T_{\omega(c)} : t \rightarrow u.
$$

This is the only condition that crosses trees. It is the plan-level form of Parnas's criterion for decomposing systems into modules. Parnas argued that a module should be understood as "a responsibility assignment rather than a subprogram", and that the right criterion for drawing module boundaries is not the steps of processing but the design decisions likely to change: "Every module in the second decomposition is characterized by its knowledge of a design decision which it hides from all others" (Parnas, 1972, pp. 1054, 1056). The decomposition that followed a flowchart spread knowledge of the line-storage format across every module, so that a change to it "would result in changes in every module", while the decomposition by hidden decision confined the change to one (p. 1055).

In a portfolio, the concerns in $\omega$ are exactly the decisions most likely to change and most expensive to change everywhere: where credentials are kept, which language-model providers are used and how they are called, how logging is done, how applications are deployed. The episode that prompted this dissertation's companion work on credentials (Chapter 7) is Parnas's flowchart decomposition reproduced across repositories: each product that needed a model provider had grown its own key lookup, so that a single revoked key had to be found and replaced in several places, and an environment variable set at some earlier time silently took precedence over the key the owner had just replaced. The one-owner condition is the rule that prevents this from recurring, and the requires link is the interface: the consuming product's story names the capability it needs, not how it is achieved.

Parnas also distinguished two properties that are easily confused. A system has a hierarchical structure "if a certain relation may be defined between the modules or programs and that relation is a partial ordering", the relation being "uses" or "depends upon"; but "hierarchical structure and 'clean' decomposition are two desirable but *independent* properties of a system structure" (Parnas, 1972, pp. 1057–1058). The paradigm keeps the two apart in the same way. The parent tree is the decomposition; it should be clean in Parnas's sense, which is what covers, disjoint, no buckets and one owner ask for. The requires relation is the "uses" ordering; it should be a partial order, which is the condition of the next section. Neither implies the other, and both are checked.

### 3.4 The requires graph as a partial order

The requires relation is the second relation on $T$. The paradigm asks that it be a strict partial order: irreflexive, transitive in effect, and above all acyclic.

$$
\nexists\, t_1, \dots, t_k : t_1 \rightarrow t_2 \rightarrow \dots \rightarrow t_k \rightarrow t_1.
$$

A cycle means that some piece of work can never start. Acyclicity is also what allows the graph to be layered into the build waves of Chapter 4.

Parnas listed what such an ordering buys a system: "parts of the system are benefited (simplified) because they use the services of lower levels", and "we are able to cut off the upper levels and still have a usable and useful product", so that one can "'prune' off the upper levels of the tree and start a new tree on the old trunk" (Parnas, 1972, p. 1057). The plan inherits both benefits. A product's stories are simpler because they require platform stories instead of reimplementing them, and a portfolio can stop at any milestone with everything below it complete and usable, which is exactly the property the release sequence of each product is designed to have.

The planning literature gives a sharper reason for insisting on the order. Erol, Hendler and Nau showed that general hierarchical task network planning is undecidable, and that "handling interactions among non-primitive tasks is the most difficult part of HTN planning. In particular, if subtasks in the expansions for different tasks can be interleaved, then planning is undecidable, even if no variables are allowed" (Erol, Hendler & Nau, 1994, p. 1128). Restrictions that limit those interactions bring planning back within reach; one of them is a level mapping in which "tasks can be expanded into only lower level tasks, establishing an acyclic hierarchy" (p. 1126). The result is about automated planners, not human or agent ones, and should not be stretched: nobody claims that a portfolio plan is a planning problem in their formal language. But it identifies where the difficulty lies, and the paradigm's response is the one their analysis suggests. Interactions between compound items are made explicit as requires links rather than left to be discovered, and the parent relation is a strict hierarchy with no item expanding into one of its own ancestors.

Two practical rules follow, and both were needed in the implementation. First, a requires link from an item to its own ancestor, or from an ancestor to its own descendant, expresses an order among siblings and not a dependency of the whole subtree; the waterfall generator of Chapter 4 had to be corrected to read such links that way, after a first version reported 173 spurious cycles that a check of the database itself showed did not exist (Chapter 7). Second, a requires link to a container stands for links to all of its open leaves, because a container is done only when they are.

### 3.5 What "most abstract" means, and how to check it

The owner's instruction that set this work in motion asked that "each feature is the most abstracted it can be, and each epic has the most abstracted features". The phrase needs a definition before it can be tested.

#### 3.5.1 A definition

An item is **maximally abstract** at its level when two things hold. It satisfies the vocabulary condition, so nothing from below appears in its name. And raising its name one step further would lose the ability to say whether it is done. "Vault owns every credential" is maximally abstract for an epic: it names no capability, file or step, and it can still be checked (find a credential not owned by the vault). "Vault is good" is more abstract and useless, because nothing would ever show it to be done or not done. "Vault has a dashboard" is checkable but is a capability, a feature-level statement that has been promoted to an epic.

So maximal abstraction is a two-sided bound. From below, the vocabulary condition stops a name from being too concrete. From above, decidability stops it from being too vague. An item is in the right place when it is as high as it can go while remaining decidable.

The same bound applies to sets of siblings. An epic "has the most abstracted features" when each of its features is maximally abstract at the feature level and together they partition the epic (covers and disjoint). A set of features that is individually well named but overlapping, or that leaves part of the epic uncovered, fails the second half of the instruction even if every name passes.

#### 3.5.2 What can be checked mechanically

Only part of this can be checked by a program. Decidability and covering depend on meaning. The vocabulary condition can be approximated, because the vocabulary of the task level is distinctive: file extensions, paths, identifiers in the form of class or method names, and endpoints. A bucket name is a short list of words. An activity verb at the start of an epic or feature name ("fix", "refactor", "migrate") signals an item named for work rather than outcome.

The implementation's hierarchy lint (`lint-hierarchy.ps1` in the shared agent standard) applies exactly these approximations to every open epic and feature in the portfolio. It flags a name that contains code vocabulary, a bucket, or a leading activity verb, and separately lists epics that have only one feature. That last check is not a failure; a single-feature epic is legitimate when the outcome really is one capability. It is a prompt to check whether the epic is really a feature, or whether sibling features are missing, which is a covering failure.

The lint is a coarse proxy and is reported as one. It will pass a name that is vague but contains no forbidden words, and it can flag a legitimate name that happens to match a pattern. Its value is as a measure that is the same before and after a change, applied to every item without judgement. Taken shortly after the second consolidation pass began, it found that 1,011 of 1,079 open epics and features passed (93.7 per cent), with 57 names containing code vocabulary, 10 buckets and 4 leading activity verbs, and 37 single-feature epics to re-check (pre-registration, measurement notes). Chapter 7 reports the same measure after the pass. The pre-registered criterion C2 asks for at least 90 per cent and an improvement; the baseline already exceeds the threshold, which says as much about the coarseness of the proxy as about the plan, and Chapter 9 weighs it accordingly.

#### 3.5.3 What only judgement can check

Covering and decidability remain matters of judgement, and the paradigm places that judgement deliberately. Agents apply the rubric when they write or revise a level; the specification of each product (`docs/SPEC.md`) holds the same hierarchy in prose, with acceptance lines under every story, so that a reader can see whether the stories add up to their feature; and the human owner, working at the source, reads the levels that matter most to the vision. The claim tested in this dissertation is not that abstraction can be computed but that, once the conditions are written down, agents apply them well enough that a human need only read the top of the hierarchy.

### 3.6 Relation to prior work, and what is new

Each condition in this chapter has a precedent. It is worth being exact about how the paradigm differs from each.

**Stepwise refinement** (Wirth, 1971) supplies the top-down construction and the principle of deferring representation decisions. Wirth's subject was one programmer refining one program, with the refinements held in the programmer's head and recorded only in the successive versions of the program. In the paradigm, refinement is done by many agents, at different times, often without access to one another's reasoning, so every level must be written down as a persistent artefact that another agent can read. The ticket tree is stepwise refinement externalised.

**Levels of abstraction** (Dijkstra, 1968) supply the idea that a level is defined by what it no longer mentions, and the bottom-up order of construction and testing: "Starting at level 0 the system has been tested, each time adding (a portion of) the next level only after the previous level has been thoroughly tested" (Dijkstra, 1968). Dijkstra's levels were layers of a running system. The paradigm's levels are layers of a plan; the bottom-up order of building is the subject of Chapter 4.

**Information hiding** (Parnas, 1972) supplies the criterion for drawing boundaries between owners, and the distinction between a clean decomposition and a hierarchical uses-ordering. Parnas's modules were within one system. The paradigm applies his criterion across a portfolio, at the level of products owning concerns, and enforces it on the plan before code exists: a story in the wrong product is a decomposition error caught before anyone writes the duplicated client.

**Work breakdown structures** (NASA, 2021) supply the requirement that the structure define all of the work, and that it be organised by product, not by function or organisation. The paradigm keeps both and adds the vocabulary condition, which a work breakdown structure does not state in this form, and the explicit requires graph, which project practice keeps in a separate schedule.

**Hierarchical task networks** (Erol, Hendler & Nau, 1994) supply the reduction semantics of covering and the observation that interactions between compound tasks are where the difficulty lies. A hierarchical task network planner searches for decompositions using methods written in advance. In the paradigm the decompositions are written by language-model agents and checked by rubric and review; there is no method library and no search. What carries over is the structure, not the algorithm.

What is new, then, is not any single condition but their combination in one rubric applied by agents to a whole portfolio; the cross-tree ownership condition expressed as requires links between products; and the claim, which later chapters test, that a plan satisfying these conditions lets a human direct the work from its top level only.

### 3.7 Limits of the model

Four limits should be stated now so that they are not discovered later.

First, the conditions are necessary for a plan that agents can build in parallel without duplication or omission; they are not sufficient for a plan that is good. A perfectly abstracted, covering, disjoint hierarchy can describe the wrong product. That is why the paradigm places the vision above every level and the human at the vision.

Second, covering and maximal abstraction depend on meaning and cannot be fully automated. The lint measures a proxy. A hierarchy can pass it and still contain features that do not add up to their epic.

Third, the model treats the hierarchy as fixed at a moment, while real plans change. Wirth's insistence on being able "to revoke earlier decisions, and to back up, if necessary even to the top" (Wirth, 1971, p. 227) applies: the paradigm expects levels to be reopened, re-parented and closed as wont-do, and the ticket history keeps each change. Whether agents revise the upper levels when the lower ones reveal a mistake, rather than patching below, is an empirical question for Chapter 7.

Fourth, Dijkstra's report carries a warning that applies to any method that relies on structure for correctness: the Eindhoven group's first major mistake was attending for too long to "a perfect installation" and only late to "the 'pathology'" (Dijkstra, 1968). A plan that describes only the intended path will be wrong about failure: about revoked keys, broken checkouts, interrupted sessions and a ticket database that times out under load. Chapter 7 records how many such pathologies the implementation met, and the paradigm's answer to them, which is to file each as a ticket in the tree like any other work.

### 3.8 Summary

The paradigm's hierarchy is a tree of tickets whose levels answer different questions and use different vocabularies, together with an acyclic requires graph and a table of owned concerns. Five conditions define a good hierarchy: the vocabulary condition (a level never names what lives below it), covers, disjoint siblings, no buckets, and one owner per concern. An item is maximally abstract when it satisfies the vocabulary condition and could not be stated more abstractly without becoming undecidable. Part of this can be checked by a lint; the rest is placed with agents applying a written rubric and with the human at the source. The conditions descend from stepwise refinement, levels of abstraction, information hiding, work breakdown structures and hierarchical task network planning; their combination, applied by agents to a portfolio, is the paradigm's contribution. Chapter 4 turns from the shape of the hierarchy to the order in which it is built.

## Chapter 4 — Reverse Traversal

### 4.1 Plan down, build up

Chapter 3 described the plan as a tree: a milestone holds epics, an epic holds features, a feature holds stories, and a story holds tasks, each level as abstract as it can be and each parent fully covered by its children. A tree says what the work is. It does not say in what order the work can be done, and it does not say what can be done at the same time. This chapter supplies both. It argues that a plan made from the top should be built from the bottom, that the order in which the bottom can be built is fixed by a second structure laid over the tree, a graph of prerequisites, and that layering that graph into waves gives a fleet of agents a schedule they can work without a coordinator deciding, item by item, who does what next.

The whole movement runs in two directions. Planning runs downstream: a written vision becomes a product specification, the specification becomes milestones, and the milestones are cut into epics, features, stories and tasks (Chapter 5 treats the source). Building runs upstream. Nothing above a task is ever worked directly. An agent picks up a task, changes code, commits, and closes the task; when the last task under a story closes, the story closes; when the last story under a feature closes, the feature closes; and so on until an epic closes and a milestone's last epic brings the milestone within reach of its acceptance checks. The traversal of the tree in building is therefore the reverse of its traversal in planning. Hence the chapter's title.

Reverse traversal is not new as a pattern. Every bottom-up assembly, from a bill of materials to a compiler's build of its own dependencies, does something like it. What is particular to the setting studied here is who does the traversing. The builders are not a team of people who can agree in a meeting what to do next. They are many short-lived agent sessions, often running in parallel on several accounts, each started with a single ticket and no memory of the others. For such builders the plan must carry the schedule inside itself. The rest of this chapter describes how the MindAttic portfolio does that and what goes wrong when it does not.

### 4.2 Two structures over one set of tickets

Every ticket in the MindAttic ticket database can carry links to other tickets. Two kinds matter here.

The **part-of** link builds the tree of Chapter 3. A task is part of a story, a story part of a feature, and so on. Each open ticket has at most one parent, and the level labels (`level:epic`, `level:feature`, `level:story`, `level:task`) say which rung of the ladder it occupies. A ticket with open children is a *container*: it is never handed to an agent, and it closes when its children do.

The **requires** link builds a second structure, a directed graph of prerequisites. "A requires B" means A should not start until B is done. Unlike part-of, requires links may cross any boundary: two tasks in one story, two features in one epic, a story in one milestone and a story in the next, or a product's story and a platform's story in a different repository. The consolidation of 30 November 2026 used exactly such a cross-repository link when it filed the work to route one product's model calls through the shared LLM library: the product's task (PRS-T1405, in the Prose repository) requires the library's task that makes every credential come from the vault (M.LEGN-T130, in MindAttic.Legion), which in turn depends on the vault's own work (the M.VALT-T200 tree). Three repositories, one chain.

The two structures answer different questions. The tree answers *what is this for*: follow a task's parents and you reach the outcome it serves. The graph answers *what must happen first*: follow a task's prerequisites and you reach the work it is waiting for. A plan with only the tree is a catalogue; it can be complete and still give no guidance about order. A plan with only the graph is a schedule without a purpose; it can be executed and still drift from what anyone wanted. Reverse traversal needs both.

Formally, let $T$ be the set of open tickets, $P \subseteq T \times T$ the part-of relation (a forest), and $R \subseteq T \times T$ the requires relation. A ticket $t$ is a *leaf* if no open ticket is part of it. Only leaves are worked. Write $L \subseteq T$ for the set of open leaves. The problem the rest of this chapter solves is to derive from $P$ and $R$ an order on $L$ that respects every prerequisite and exposes as much parallelism as possible.

### 4.3 What a requirement on a container means

The first difficulty is that requires links are not drawn only between leaves. People and agents writing a plan naturally say that one *feature* needs another feature, or that the first story of a later milestone needs the polish-and-release feature of the earlier one. That is the right level at which to state such facts: a feature-level dependency is more abstract, and more stable, than a list of leaf-to-leaf links that would have to be rewritten each time a feature was split differently. The rubric of Chapter 3 positively prefers it.

The schedule, however, is made of leaves. So the generator must translate. Two rules do it.

**A prerequisite that is a container stands for all of its open leaves.** If a task requires a feature, the task waits until every open leaf under that feature is done. This matches what the closing rule already says: the feature is done exactly when its last leaf closes. Writing $\mathrm{leaves}(x)$ for the open leaves in the subtree of $x$ (with $\mathrm{leaves}(x) = \{x\}$ when $x$ is itself a leaf), a requirement $a \mathrel{R} b$ contributes the prerequisites $\mathrm{leaves}(b)$.

**A leaf inherits the prerequisites of its containers.** If a feature requires another feature, every leaf under the first must wait for every leaf under the second. Otherwise a requirement stated at the feature level would constrain nothing, since features are never worked. So the prerequisites of a leaf $\ell$ are gathered from $\ell$ itself and from each of its open ancestors:

$$
\mathrm{pre}(\ell) = \bigcup_{s \in \{\ell\} \cup \mathrm{anc}(\ell)} \; \bigcup_{(s, b) \in R} \mathrm{leaves}(b) \setminus \{\ell\}.
$$

These two rules are simple, and in the first version of the waterfall generator they were the whole of the translation. They were not enough, and the way they failed is instructive.

### 4.4 A worked failure: 173 cycles that were not there

The generator in the MindAttic agent standard, `build-waterfall.ps1`, was written on 30 November 2026 to produce the portfolio's waterfall: every open leaf in every repository, placed into build waves (Section 4.5). Its first run over the live database reported 1,321 open leaves in 90 repositories, laid out in 27 waves, and 173 prerequisite cycles. A cycle is a fatal defect in a schedule: if A waits for B and B waits for A, neither can ever start. A hundred and seventy-three of them would have meant that the plan, freshly re-verified across the whole portfolio, could not be built.

The database itself disagreed. Its own consistency check (`tickets db check`), which looks for prerequisite cycles among the links as written, reported none. The cycles existed only in the generator's translation, and the cause was the inheritance rule of Section 4.3 applied to a pattern the plans used often: a container requiring something inside its own subtree.

Consider a feature $F$ with two stories, $S_1$ and $S_2$, where the plan says that $S_2$ comes after $S_1$. There are two natural ways to write that. One is to link the stories directly: $S_2 \mathrel{R} S_1$. The other, which some agents used when they meant "this feature starts with $S_1$", is to link the feature to its own first child: $F \mathrel{R} S_1$. Under the inheritance rule, every leaf under $F$ inherits $F$'s prerequisite. The leaves under $S_2$ therefore wait for the leaves of $S_1$, which is the intended order. But so do the leaves of $S_1$ themselves: each leaf of $S_1$ inherits from $F$ a requirement on all the leaves of $S_1$, excluding only itself. When $S_1$ has two or more leaves, each waits for the others. That is a cycle, and the generator was right to report it, given the rules it had. The rules were wrong.

The repair was to read such links as what their authors meant. A prerequisite that lies inside the requiring ticket's own subtree, or that is one of the leaf's own containers, orders siblings; it is not a dependency of every leaf beneath the requiring ticket. So when the generator gathers inherited prerequisites from an ancestor $s$ of a leaf $\ell$, it skips any requirement $(s, b)$ for which $b = s$, $b$ lies below $s$, or $b$ lies above $\ell$. A requirement stated on the leaf itself is still taken at face value. With that one change the same database produced 1,321 leaves in 15 waves and no cycles. The wave count fell as well as the cycle count, because the spurious requirements had also lengthened chains that were not cycles: leaves held back behind their own siblings.

The episode is reported here at length for three reasons. First, it shows that the translation from an abstract plan to a concrete schedule is itself a design decision, and that a plausible rule can encode an intention nobody had. Second, it shows the value of an independent check: the database's own cycle report, which looks only at links as written, is what showed the defect to be in the generator and not in the plans. Third, it illustrates a recurring feature of this paradigm. A plan written by many agents at a high level of abstraction will contain idioms, ways of saying "first do this", that no single author designed. The tools that read the plan have to be robust to those idioms or the plan has to be normalised. Here the tool was made robust; the alternative, rewriting every self-referencing link, would have touched hundreds of tickets for no gain in meaning.

### 4.5 Waves: layering the graph

Once every leaf has its set of prerequisites, ordering the leaves is a classic problem. The prerequisite relation, if it has no cycles, is a partial order, and any total order consistent with it is a *topological order*. Procedures for computing one are old and well understood. Kahn's 1962 paper in *Communications of the ACM*, which gave the activity networks of program evaluation and review technique (PERT) as its example, presented a general method for topological sorting of networks larger than earlier procedures could handle (Kahn, 1962). The network techniques of the late 1950s, PERT for the Polaris missile programme (Malcolm et al., 1959) and the critical-path method developed at DuPont and Remington Rand (Kelley & Walker, 1959), already treated a project as a network of events and activities that must occur in a required order. The present problem is in that tradition, with two differences that matter: the activities are themselves produced and revised by the same agents that perform them, and no durations are estimated.

A single topological order would serialise the work. What a fleet needs is the opposite: to know which items can run *at the same time*. The generator therefore computes a layering rather than a sequence. Define the wave of a leaf as the length of the longest chain of open prerequisites leading to it:

$$
w(\ell) = \begin{cases} 0 & \text{if } \mathrm{pre}(\ell) = \emptyset, \\ 1 + \max_{p \in \mathrm{pre}(\ell)} w(p) & \text{otherwise.} \end{cases}
$$

Wave 0 is every open leaf with no open prerequisite: work that can start now. Wave $n$ holds every leaf whose prerequisites all lie in earlier waves and at least one of which lies in wave $n-1$. By construction no two leaves in the same wave depend on each other, so a wave can be worked in parallel in any order; and a wave can begin when the waves before it are done. The generator computes $w$ by depth-first search with memoisation, marking a node as "visiting" while its prerequisites are explored; meeting a visiting node again is how a cycle is detected and reported rather than followed.

The longest-chain definition is deliberate. It is the earliest wave in which a leaf could possibly start if every earlier leaf took one unit of time, and it is the same quantity that, with real durations instead of unit ones, gives the critical path of a project network. No durations are used here. Tasks are sized to a common budget (Section 4.7), so unit time is a reasonable first approximation, and the schedule's purpose is to expose what may run together, not to forecast a finish date.

On 30 November 2026 the layering of the MindAttic portfolio, after the fix described above, had this shape (from the generated `docs/waterfall/WATERFALL.md`):

| Wave | Open leaves | Repositories |
|---|---|---|
| 0 | 851 | 90 |
| 1 | 212 | 78 |
| 2 | 109 | 48 |
| 3 | 50 | 29 |
| 4 | 31 | 17 |
| 5 | 24 | 16 |
| 6–14 | 44 | between 1 and 6 each |

Two features of the table bear on the paradigm. First, the plan is wide and shallow: almost two thirds of all open leaves (851 of 1,321) can start immediately, and every one of the 90 repositories has work in wave 0. A fleet of any plausible size would not run out of independent work. Second, the tail is long but thin: a handful of repositories carry chains fifteen waves deep, which is where the critical path of the portfolio lies. Those long chains are what a coordinator, human or not, should watch, because no amount of added parallel capacity shortens them.

That last point has an old name. The observation usually summarised as Brooks's law, that adding people to a late software project makes it later, rests on the cost of coordinating more workers on work that cannot be divided (Brooks, 1975, cited here only for its commonly stated claim). Graham's analysis of identical processors running tasks under precedence constraints showed that even natural rules for assigning work to free processors, such as each free processor taking the first ready task on a fixed priority list, can behave badly, to the point that adding processors can lengthen the total time to finish a fixed set of tasks (Graham, 1966). The waterfall does not escape either fact. What it does is make the indivisible part visible: the wave count is a lower bound, in rounds, on how quickly the open plan can be finished, whatever the size of the fleet.

### 4.6 Asynchronous work inside a wave

A wave is a promise that its members do not depend on each other. The rest of the MindAttic machinery turns that promise into asynchronous work.

The ticket queue (`tickets ticket queue`) lists open tickets in priority order. Priorities are derived from the tree, not set per task: each epic has a band (for example 900, 800, 700 for the first three epics of a milestone) and each feature a rank within its epic's band (990, 980, ...), and every story and task beneath a feature takes the feature's number. The queue therefore presents, within whatever a worker is allowed to take, the top epic's top feature first. A dispatcher (the Orchestrator, or the `/allocate` command running inside a single session) gives each free agent the highest-priority leaf whose prerequisites are done. Two agents on two different accounts, in two different repositories, never need to know about each other: if their leaves are both in the current frontier, the prerequisite graph has already established that they are independent.

This is the sense in which the plan carries its own schedule. Nobody computes a timetable. A worker asks "what is ready?" and the answer comes from two facts stored in the database: which tickets are closed, and which links remain. The waterfall document is a picture of that answer for people. The dispatch itself needs only the links.

The same property explains why the paradigm tolerates interruption. During the consolidation runs described in Chapter 7, the account doing the work hit its five-hour usage limit twice; agents stopped mid-job, and work resumed in the next window by sending each stopped agent the instruction to continue. Because state lived in tickets and commits, not in any agent's memory of a schedule, nothing needed to be replanned. Agents that had filed half their tickets were told to check what already existed before filing more. The schedule after the interruption was the same schedule, minus what had closed.

### 4.7 The unit at the bottom: minnows, not whales

Reverse traversal only works if the leaves are small enough to be finished. The MindAttic standard fixes the size of a task by budget rather than by feel. A task is what one agent session can do within the Orchestrator's unit budget, 80,000 uncached tokens by default: one subagent, one commit, one ticket. The owner's phrasing, recorded in the standard on 21 November 2026, was to "stop biting off whale sized tasks and instead eat minnows until you have a whale's weight of work completed."

The budget does three jobs in the traversal. It makes unit time a fair approximation in the wave model, since every leaf is about the same size. It bounds the damage of a failed attempt: a task that goes wrong costs at most one budget, and its partial work is either landed or discarded as one commit. And it forces the plan's lowest level to be concrete. A leaf that cannot be done within one budget is, by definition, not yet a task.

Not every leaf is a task when it enters the queue. Under the release sequences adopted in the 30 November consolidation, a milestone after the active one is written as approved stories without tasks: the spec says what the behaviour is and how it will be accepted, and the splitting into tasks is deferred. When the queue reaches such a story, the worker's first act is a *plan pass*: it sizes the story and either marks it as a task, if it fits the budget, or splits it into child tasks and stops. The split changes the tree beneath the story but not the graph above it: the story's prerequisites now constrain each new task through the inheritance rule of Section 4.3, and anything that required the story now waits for all its tasks. Deferring the split is itself an application of the paradigm. The most concrete level is written last, by the agent closest to the code, at the moment it is needed, while everything above it was fixed from the source.

The overrun rule closes the loop. An agent that finds itself past the budget lands what is complete, splits the remainder into child tasks, and stops. Work never accumulates as a large unlanded change held by one session.

### 4.8 Roll-up: how building climbs the tree

Closing is where the traversal visibly runs upward. When a task's commit lands, the agent closes the task. The database then checks the task's parent: if it has no open children left, it closes too, and the check repeats one level up. A single closing task can therefore close a story, a feature, an epic and, through the epic, complete the last member of a milestone, at which point the milestone's acceptance checks (a build, the existence of a published artefact, a harness run, or the owner's sign-off) decide whether it is reached.

Two details keep roll-up honest. First, roll-up closes containers only when *all* their children are closed, so a container can never be marked done while a part of it is open. Second, the closing reason propagates: a container closed by roll-up records that its children closed it, so it is always possible to tell a feature that was judged done from one that was merely emptied. The consolidation of 30 November closed its own parent ticket in exactly this way: when the last two jobs closed after the owner unblocked their commits, the database reported the parent "closed (children done)" and, one level further, the earlier reset ticket as well.

The design choice behind roll-up is that a container has no work of its own. Anything a feature needs (documentation, a final integration, a sign-off) must be a child of it. Chapter 3's rubric forbids "bucket" containers for exactly this reason: a bucket is a place where work hides from the tree. A milestone's closing *polish and release* feature is the sanctioned form of the same need, a named feature with named stories (fit and finish, documentation current, owner sign-off), which roll-up treats like any other.

### 4.9 Failure modes

Reverse traversal makes strong assumptions, and the record of the MindAttic runs shows where they break. Four kinds of failure are worth naming, because each has a specific remedy and each recurs.

**Cycles.** A true cycle in the prerequisite graph halts every leaf on it. Section 4.4 showed a false one; true ones arise when two agents, each correctly, link their own work to the other's. The remedies are layered: the database's consistency check rejects cycles among the links as written, the generator detects and reports cycles in its translation rather than following them, and the re-verification brief for the 30 November pass required that the database's cycle check stay clean after every agent added links. None of these prevents a cycle from being proposed; together they ensure it is seen before anyone waits on it.

**Stale claims.** When an agent starts a ticket it records a claim, with its account, session and start time. A claim tells others not to take the ticket. If the session dies, the claim outlives it, and the ticket appears to be in progress forever. The consolidation briefs therefore treated a claim younger than 24 hours as live (the ticket was judged and noted but left alone) and an older one as stale (judged normally). On the morning of 30 November four tickets were claimed, all within hours; by the afternoon those claims had lapsed and the next job judged them normally. The 24-hour line is a heuristic. A claim that encoded a heartbeat, renewed while the session lived, would remove the guesswork.

**Shared-checkout hazards.** The standard deliberately has every agent work in the repository's one checkout on its main branch, with no separate branches or worktrees. Parallel agents touch disjoint files and commit by explicit path. This keeps every change layered on the latest main and avoids merge work, but it means one agent's git operation can disturb another's uncommitted files. The sharpest instance in the record is a pull command run with git's automatic stash option during the 30 November consolidation: in the MindAttic.Tickets checkout it failed to restore another agent's staged changes. The agent that ran it noticed, restored the staged state of the twelve affected files from the stash, and reported the hazard; the coordinator changed the brief within the hour to forbid any stash and to rebase only on a clean tree, and sent the change to every running agent. Nothing was lost. The lesson for the paradigm is that asynchronous parallel work needs not only independent *tickets*, which the waves provide, but also independent *effects*, which the version-control discipline must provide. The waves guarantee that two tasks do not depend on each other; they do not guarantee that two agents' tools will not collide in the same directory.

**Contention on the shared record.** All dispatch decisions read the ticket database, and under the load of a dozen agents filing and linking at once it timed out repeatedly. Agents re-ran the failed commands and checked that they had taken effect, and one ticket created half-way was repaired by hand. The traversal depends on the database being the single source of truth, so its availability is a hard requirement of the method, not a convenience. A plan that is correct but cannot be read is not a schedule.

A fifth failure is less a breakdown than a limit: **the plan is only as ordered as its links.** A prerequisite nobody recorded does not exist for the generator, and two tasks it places in the same wave may still conflict in practice. The re-verification brief asked agents to add links only where order really matters and not where it merely expresses a preference. That keeps the graph meaningful but leaves the completeness of the graph to judgement. Chapter 7 reports how many links the 30 November pass added and where.

### 4.10 What reverse traversal asks of the human

The traversal described in this chapter needs no human in its loop. Agents take ready leaves, close them, and the tree closes above them. That is the point. The human's contribution is upstream: the vision the plan descends from (Chapter 5) and the few decisions only a person can make, such as purchases, accounts and sign-offs. In the waterfall these appear as leaves like any other, often deep in a chain. One of the questions Chapter 7 takes up is how many of the portfolio's longest chains end, or pass through, a step that only the owner can take, because each such step is a point where reverse traversal waits on the source.

The claim of this chapter is narrower than the claim of the dissertation. It is that a plan written top-down as a maximally abstract tree, with prerequisites stated at whatever level is natural and translated mechanically to its leaves, yields a schedule that many independent agents can work in parallel without central assignment, that survives interruption without replanning, and that shows by its own shape where parallel capacity cannot help. The MindAttic waterfall of 30 November 2026, 1,321 leaves in 15 waves with 851 startable at once, is one instance of that schedule. Whether such schedules are actually followed to the end, and whether following them produces the products the source describes, is the subject of the chapters that follow.

## Chapter 5 — Single Source

### 5.1 The problem of many paths

Chapters 3 and 4 treat one plan at a time. Chapter 3 gives a single tree of epics, features, stories and tasks, and asks that each level be as abstract as it can be and that each parent be exactly covered by its children. Chapter 4 adds the prerequisite graph and shows how the open leaves of that tree fall into waves that can be built in parallel. Both arguments are local to a tree. Neither says anything about what happens when there are a hundred trees.

That is the situation this dissertation studies. The MindAttic workspace held 102 repositories in the ticket database at the start of the study period, 90 of them active, each with its own plan (Chapter 7 gives the counts and their sources). Every one of those plans can satisfy the rubric of Chapter 3 and still be wrong, because each can be locally coherent and globally redundant. Two repositories can each build, with impeccable internal abstraction, the same capability twice. Three can each assume a different answer to the same question. A product can quietly grow its own version of something the platform already owns, and the duplicate will pass every local check because nothing local is violated.

The owner of the portfolio described the symptom directly, in the request that opened the second consolidation pass: "everything is getting too many different paths and it's not consolidating" (ticket MAT-T360). The word *paths* is apt. A portfolio of agent-built repositories sprawls: work spreads into paths that each look purposeful from inside and that, taken together, carry the same work in several directions at once. This chapter is about how to make the sprawl one plan again. Its answer has three parts. There must be one written source from which every plan flows (Section 5.2). That source must say, for every concern that more than one product needs, which single repository owns it (Section 5.3). And a product that needs an owned concern must *require* the owner's story rather than build its own (Sections 5.4 and 5.5). The rest of the chapter places the human in this structure (Sections 5.6 and 5.7), relates it to Conway's law and to the current practice of platform teams (Section 5.8), and states its limits (Section 5.9).

### 5.2 The source: a written vision

The source is a document. In the workspace it is `docs/ECOSYSTEM.md`, written on 2026-11-30 under ticket MAT-T462. It is short, under a hundred lines, and it does four things.

First, it states the vision in one paragraph: the portfolio is one person's studio, in which "the owner holds the vision; a fleet of LLM agents plans, builds, ships and maintains every product", and the platform exists "so that each product can stay small, consistent and finishable".

Second, it draws the flow of authority that gives the paradigm its name:

```
ECOSYSTEM.md (the vision, owned by the owner)
  -> repo docs/SPEC.md (the whole product, on paper)
     -> milestones in build order (docs/RELEASE.md: the current finish line)
        -> epics -> features -> stories -> tasks (one agent session each)
```

Third, it divides the repositories into two layers: the *platform*, which is the studio itself and is built once, and the *products*, which are what the studio makes. Fourth, and most important for this chapter, it gives a table of concerns, each with exactly one owner repository and one rule for everyone else.

The document also states its own precedence: "When a repo's plan disagrees with this page, this page wins until the owner changes it. The owner edits this page; agents edit everything downstream of it." That sentence is the whole of the source's authority. It does not rely on any mechanism other than the agents' instruction to read the document before planning, and the rubric's demand (Chapter 3) that every repository's specification state, in its first section, which part of the vision it serves and, in its sixth, which platform repositories it uses.

Why must the source be written? Brooks argued that the essence of a software entity "is a construct of interlocking concepts", and that "the hard part of building software [is] the specification, design, and testing of this conceptual construct, not the labor of representing it" (Brooks, 1986). In a human team the conceptual construct lives, imperfectly, in the heads of the people who share it, and is refreshed by conversation. A fleet of LLM agents has no shared head. Each agent session begins without memory of the others; what it knows of the construct is what it reads. If the construct is not written, every agent reconstructs it from whatever fragments it encounters, and different agents reconstruct different constructs. The sprawl forms not because agents disobey the vision but because they never received the same one. A written source is therefore not a documentation nicety in this paradigm. It is the only channel through which the conceptual construct can reach the builders at all.

The source must also be *upstream* of the plans and not a summary of them. A portfolio overview generated from the plans (the workspace had one, `docs/PORTFOLIO.md`, produced by the reset of MAT-T319) describes the sprawl faithfully, including its redundancies. The source is the reverse: it says what the plans should be, and the plans are corrected to match it. The difference is the direction of the arrow, and Section 5.7 shows how that direction is maintained in practice.

### 5.3 One owner per concern

The table at the heart of the source lists concerns such as credentials and settings, LLM calls, the plan, agent execution, scheduled jobs, app-to-app messages, shipping, notifications, logging, file storage, document export, user-interface controls, sign-in, browser and media capture, automation drivers, engine kits, scholarly writing, the art pipeline and the documentation hub. For each it names one owner repository (MindAttic.Vault for credentials, MindAttic.Legion for LLM calls, MindAttic.Tickets for the plan, and so on) and states one rule for every other repository: for credentials, "every key and setting resolves through Vault; no key in env vars, app config or device files"; for LLM calls, "every chat, vote, judge or embedding call goes through Legion; no product keeps its own provider client".

The first law of the source generalises the table: "A product never re-implements a platform concern. When it needs something the owner repo lacks, that becomes a story in the owner repo, and the product's story `requires` it."

The principle is old. Parnas's argument for modular decomposition was that "it is almost always incorrect to begin the decomposition of a system into modules on the basis of a flowchart", and that one should begin instead "with a list of difficult design decisions or design decisions which are likely to change. Each module is then designed to hide such a decision from the others" (Parnas, 1972). A concern in the source's table is exactly such a decision. Where API keys are kept, how a key is checked, which endpoint a provider is reached at, how a failure is classified: these are decisions that are difficult and that change. Parnas's criterion assigns each to one module that hides it. The source applies the same criterion one level up, to repositories instead of modules, and adds an owner, because in a portfolio built by agents the question is not only which component hides a decision but which plan is allowed to change it. Brooks makes the same point from the other side: software parts are unalike "at least above the statement level", and "if they are [alike], we make the two similar parts into one, a subroutine" (Brooks, 1986). One owner per concern is the portfolio-scale version of making two similar parts into one.

What is new in the agent setting is how cheaply the principle is violated. A human engineer who needs a capability the platform lacks faces a social cost in asking the platform's owner for it and a time cost in waiting; building a local version is tempting but at least deliberate. An agent working one task in one repository faces neither cost and has no reason to know the platform version exists unless it is written down where the agent will read it. The local version is the path of least resistance, and it is taken silently. A portfolio of agents therefore needs the ownership rule to be explicit, centrally written and checked, more than a human team does.

### 5.4 A case: four answers to "which key?"

The clearest evidence for the rule in this study came from the portfolio's own credentials, and it came unplanned, in the middle of the consolidation work. It is worth telling in detail because every element of the paradigm appears in it.

On 2026-11-30 two repositories, MindAttic.Vault and MindAttic.Legion, could not commit their documentation: both run a pre-commit hook that checks, live, that the "trusted" panel of LLM provider keys still authenticates, and a key had failed. The owner asked which keys needed attention. A probe of every stored key against each provider's free model-listing endpoint found that the Anthropic, OpenAI and Groq keys were rejected with HTTP 401, the Google Gemini key with "API key not valid", the OpenRouter key with "User not found", and that the DeepSeek key was valid but its account balance stood at −0.01 USD (recorded in `MindAttic.Vault/docs/research/llm-provider-catalog.md`). The same probe found four user environment variables, `OPENAI_API_KEY`, `OPENAI_TUTOR_API_KEY`, `OPENAI_IDIOTPROOF_API_KEY` and `DEEPSEEK_API_KEY`, holding keys outside the vault altogether.

The dead keys were an operational problem. What the investigation that followed found was an architectural one. A read-only survey of the workspace, made to answer the owner's question of whether Legion was "still wired into everything", showed that the concern of LLM credentials had at least four answers.

The first answer was Vault's own resolver. Its source documents a precedence chain, "explicit DI > env var > vault providers.json > database / fallback" (`MindAttic.Vault/Resolution/KeyResolver.cs`, lines 9 to 14). An environment variable therefore *wins over* the vault. A dead `OPENAI_API_KEY` on the machine would override a good key in the vault, and replacing the vault's key would change nothing. The component meant to own credentials had, in its own resolution order, ceded ownership to whatever the machine's environment happened to contain.

The second answer was a provider list. The workspace held four separate lists of LLM providers: Vault's `ProviderCatalog.cs` with 26 entries, Legion's `LlmProviderCatalog.cs` with 13, Vault's desktop `KeyTester.cs` with 13, and Legion's `LegionClient.cs` with 13 endpoint entries. They did not agree. Legion reached the Moonshot (Kimi) model at `https://api.moonshot.cn/v1/chat/completions` (`LegionClient.cs`, line 139) and pointed users to `platform.moonshot.cn` for keys, while Vault's catalog and its key tester used `platform.moonshot.ai` and `https://api.moonshot.ai/v1/models` (`ProviderCatalog.cs`, line 37; `KeyTester.cs`, line 56). The two domains belong to different Moonshot platforms, and the provider research recorded in the same research file found that a key issued on one is rejected on the other. A Kimi key stored in Vault and verified by Vault's tester would have failed when Legion used it, and the failure would have read as a revoked key.

The third answer was the products' own clients. The survey found Prose, the largest application in the portfolio, calling providers through Legion but also through its own clients (a multi-model service, an Anthropic tool client, an OpenAI tool-calling client and others), each with its own idea of how a provider is reached. The fourth was a device: the Claudia voice-assistant hardware project shipped an environment template with slots for Anthropic, OpenAI and ElevenLabs keys, provisioned outside the vault entirely.

None of this was the product of a bad decision. Every element was locally reasonable when it was written. The resolver's precedence chain mirrored one documented in IdiotProof, a reasonable consistency choice at the time. Legion's catalog was built for Legion's needs. Prose's clients predate some of Legion's capabilities. The template was the simplest way to get a device talking. The sprawl formed exactly as Section 5.3 predicts, one locally sensible channel at a time, because no single written source said that credentials belong to Vault and LLM calls to Legion, and nothing checked whether a plan honoured it.

The owner's response is worth recording in their own words, because it shows the human role this chapter argues for. The owner did not specify a resolver change or an endpoint fix. They said that a dashboard should show every key and credit with "exactly what's wrong and what I need to fix it ... then provide the URL"; that "it's probably Vault since Vault stores all the keys already, no reason not to act as the reviewer and fixer"; that "Legion needs to always lean on Vault for all credentials"; that there should be "no separated LLM api keys anywhere, it all goes back to the vault"; and that the provider list should cover "ALL of the major LLM players", starting from a published top ten (ticket M.VALT-T200 and its notes). And, unprompted, they named the reason: "this is why there needs to be a LLM Health Dashboard; it's too many moving parts to maintain individually, especially with each being a totally separate architecture."

Every one of those sentences is a statement about ownership, not about code. Together they amount to two rows of the source's table: credentials belong to Vault, LLM calls belong to Legion, and nothing else holds a key. The agents turned them into a tree. Under the epic M.VALT-T200, "Vault owns every credential", the plan has four features, each a capability rather than an activity in the sense of Chapter 3: "Every major provider cataloged" (M.VALT-T201), "Check and diagnose every key" (M.VALT-T202), the "LLM Health Dashboard" (M.VALT-T203) and "Vault is the only key source" (M.VALT-T204), with ten tasks beneath them (M.VALT-T205 to T214), the first of which is to make the resolver read the vault only. The work that belonged to other repositories was not written into Vault's plan. It was filed in the owners' own trees and linked: Legion's "Credentials only from Vault" feature (M.LEGN-T129), whose task to remove Legion's own key-lookup override and correct its Kimi endpoint (M.LEGN-T130) is the prerequisite of Prose's task to move its own LLM clients onto Legion (PRS-T1405), and whose task to make Legion's health check use Vault's probe (M.LEGN-T131) *requires* Vault's diagnosis story (M.VALT-T208); and Claudia's "Device keys from Vault" task (HC-T45). The four separate answers to "which key?" are, in the plan, being collapsed into one, and the order in which that happens is not left to chance: it is carried by the prerequisite links into the waterfall of Chapter 4.

### 5.5 Why require rather than re-implement

The rule that a product *requires* the owner's story, instead of building its own version, can look bureaucratic. A product that needs a capability now must wait for another repository's plan to deliver it. In a human organisation that wait is often the reason the rule is broken. In this paradigm the rule earns its cost in four ways, each of which the credential case illustrates.

The first is a single point of repair. When the concern has one owner, a defect in it is fixed once. Under the four-answer arrangement of Section 5.4, correcting the Kimi endpoint would have meant finding and changing every list that names it, and the survey that found the four lists was itself a chance discovery. With one owner the endpoint lives in one catalog, which every consumer reads.

The second is that drift becomes visible as a missing edge. In the plan, ownership is represented by a prerequisite link from the product's story to the owner's story. A product story that needs credentials and has no `requires` link to a Vault story is either not using credentials or using them some other way. Both are checkable. The single-source brief asks every per-repository job to look for exactly this, a product story "that implements a platform concern (its own LLM client, its own key lookup, its own logger, auth, deploy, UI control, bus, scheduler ...)", and to reword it to use the owner and add the link (`docs/portfolio-consolidation/SOURCE_TO_SEA_BRIEF.md`, step 3). Without the rule, duplication has no representation in the plan and can only be found by reading code.

The third is that the wait is scheduled rather than discovered. Chapter 4 showed that the prerequisite graph determines the waves in which work can be built. When a product story requires an owner's story, the waterfall places the product story in a later wave than the owner's. The product is not blocked by surprise. It is sequenced, and the sequencing is visible to everyone, including the owner, who can see from the waterfall that Prose's migration to Legion cannot start until Legion's Vault-only lookup is done. The cost of the wait is real, but it is paid in the open.

The fourth is that the owner's repository grows in the right place. When a product needs something the owner lacks, the rule turns the need into a story in the owner's plan. The platform therefore accumulates exactly the capabilities its products need, at the level of abstraction its own specification sets, instead of each product accumulating a private variant. Team Topologies describes the aim of a platform in similar terms, as "platforms that provide just enough capability without unnecessary complexity" (Team Topologies, n.d.). The require-don't-re-implement rule is one way to reach a platform of that size: capabilities enter the platform when, and only when, a product story requires them.

There is one discipline the rule imposes on the agents that the human case does not need. In the single-source pass the per-repository jobs were forbidden to file stories into another repository's plan: an agent that found a missing owner story had to report it, and the coordinator filed it ("do not file it in that repo: list it in your report as 'missing owner story'", brief step 3). The reason is concurrency. Thirteen jobs ran at once, and an owner repository such as Vault was the target of several of them. Letting each job write into Vault's tree would have produced duplicate stories under different names, the sprawl again, one level up. Routing every new owner story through one coordinator kept the owner's plan single-authored. Section 5.7 returns to this as a general property: in this paradigm, each level of the plan has one author at a time.

### 5.6 The human at the source

The credential case shows the division of labour the paradigm proposes. The owner made no decision below the level of the source. They did not choose the resolver change, the endpoint, the tree's features, the order of tasks or the files to edit. They stated who owns what, what they wanted to see, and what should never happen again. The agents did everything else: they surveyed the code, found the four answers, researched more than twenty provider APIs from their official documentation, filed twenty tickets across four repositories with the right prerequisite links, and wrote the result into Vault's specification.

This is the role Chapter 1 calls the *visionary*, and the source is the place where that role acts. The single-source standard defines it plainly: "The owner works at the source: the vision, the specs, the milestone order, purchases and accounts, and the sign-offs a person must give. Everything below the source is agent work." It also says what agents do when the source is silent: an agent "picks the reading that best fits the vision, records the call in the spec's change log for the owner, and keeps going; when the work no longer fits the vision, it is closed wont-do" (`mindattic-agent-standard/docs/single-source.md`, Section 4).

Brooks argued that "great designs come from great designers", and that the software that "excited passionate fans" was the product "of one or a few designing minds" (Brooks, 1986). That argument concerned designers who also built, or who worked with builders who shared their conception through long collaboration. The paradigm studied here makes a narrower and more testable claim. It does not say the owner is a great designer. It says that if one mind holds the conception and writes it at the source, a fleet of builders who cannot share that mind's memory can still build to it, because the source is the only thing they all read and the rubric of Chapter 3 forces each level of their plans to trace back to it. Whether that claim holds is the subject of Chapters 7 and 8, and of the criterion C4 fixed before any result was written (`docs/PREREGISTRATION.md`): that at least 80 per cent of the owner's instructions in the studied period be vision-level rather than implementation-level. The credential case is one illustration, not a measurement. Its sentences are vision-level, but Chapter 7 will count all of them, including the ones that were not.

The role also has a negative definition. The visionary does not review code, does not choose between implementation alternatives, and does not resolve conflicts between two agents' plans by inspection. When two plans conflict, the conflict is settled at the source: either the source already decides it, or the source is amended and the decision then flows down. Section 5.7 shows two cases.

### 5.7 How the owner's calls flow downstream

A source that agents read but that nothing enforces would decay into a wish. Four mechanisms in the workspace carry the source's decisions down to the tickets, and two kinds of failure show where they do not yet reach.

The first mechanism is the specification. Every active repository has a `docs/SPEC.md` holding the whole product, built or not, every epic, feature and story, mirrored one to one in the ticket tree (the golden rule "the complete product exists on paper first", MAT-T360). The single-source pass adds two requirements to it: the first section opens by naming the repository's place in the source, and the sixth lists the platform repositories it uses, "by concern, exactly as the table names them". A specification that names a concern without naming its owner is visibly incomplete.

The second is the release sequence. Each specification ends in a sequence of milestones, the active one first and the finished product last, and every unbuilt story belongs to one of them. The owner's choice of what comes first is therefore expressed once, in the milestone order, and reaches every leaf through priorities that descend across the whole sequence (Chapter 4). The owner's follow-up instruction during the consolidation, "the machine can be designed complete from the beginning ... so let's build a sequential way of finishing and polishing every single ticket", was implemented as exactly this: no proposed "later" tier, every unbuilt story in an approved milestone in build order (ticket MAT-T360, note of 2026-11-30).

The third is the change log. Every specification ends with a table of dated changes, each naming its ticket. When an agent makes a call the source did not settle, the standard requires it to record the call there. The change log is how the owner, working only at the source, sees what was decided below it without reading the tickets: the record of the consolidation pass lists such calls by repository, for instance an agent's decision that a media recorder should be built on the tray icon rather than as a windowed application, flagged "the one product call I made rather than read from the docs" (`docs/portfolio-consolidation/RESULTS.md`). The owner can reverse any of them at the source, and the reversal flows down the same way.

The fourth is the "Never in the product" list. Each specification carries a list of ideas rejected for good, with reasons. A request that lands on that list is closed rather than filed. The list is the source's negative space: it lets the owner's rejections persist across sessions that do not remember them, which is otherwise the most fragile kind of decision in an agent fleet, since an idea rejected once is proposed again by the next agent that has not seen the rejection.

The two failures are instructive. The first is *conflict between downstream plans*. During the consolidation two independently written specifications disagreed. The Orchestrator's specification placed "hub-and-spoke" operation (members' machines joined into one orchestrator) on its Never list, on the grounds that cloud hosting had been closed; Relay's specification scheduled the same capability as its final milestone. A third, Agency's, reopened a hosting ticket the Orchestrator's specification cited as closed. Each specification was locally coherent. The coordinator resolved both by appeal to a source-level fact: the design that owns the capability is Relay's, so the capability stays in the product, built by Relay, and only the separate idea of cloud worker fleets stays on the Never list (Orchestrator specification, commit df906e53; `docs/portfolio-consolidation/RESULTS.md`, "Reconciliation by the coordinator"). In the paradigm's terms this is the ownership rule applied after the fact. The lesson is that independent agents writing specifications in parallel will produce such conflicts, and that a coordinator who reads across plans is needed to catch them until the source itself is complete enough to prevent them.

The second failure is *incompleteness of the source*. The first version of `ECOSYSTEM.md` did not mention four repositories, because the ticket database had never known them: AssetForge (the shared art pipeline), MindAttic.Docs and MindAttic.Docs.Wiki (the documentation hub and its site), and SendToYouTube, which turned out to be an empty repository with no commits. They were found only when a new repository was added to the database and the tool that adds repositories listed every repository it did not yet know (ticket MAT-T476). A source is only as complete as its author's knowledge of the territory, and the territory changes. The paradigm needs, and the workspace now has, a mechanical check that compares the source against the repositories that actually exist. Chapter 9 returns to this as a limitation.

### 5.8 Conway's law, its inverse, and platform teams

Conway's paper of 1968 is usually remembered by its thesis, stated in its conclusion: "organizations which design systems (in the broad sense used here) are constrained to produce designs which are copies of the communication structures of these organizations" (Conway, 1968). Two less-quoted passages bear more directly on this chapter. Conway observed that "the very act of organizing a design team means that certain design decisions have already been made, explicitly or otherwise", and concluded that "there is no such thing as a design group which is both organized and unbiased". The paper also described a life cycle of design whose first two stages are "drawing of boundaries according to the ground rules" and "choice of a preliminary system concept", after which come delegation, coordination and the consolidation of sub-designs into a single design.

Read with an agent fleet in mind, the paper says something precise. An agent fleet has a communication structure, and it is not an organisation chart. Agents in this workspace do not talk to one another. They communicate through the plan: a ticket's parent, its prerequisites, its specification, and the source. If Conway's thesis holds for such a fleet, and nothing in the argument depends on the designers being human, then the system the fleet produces will be a copy of the structure of the plan. The four answers to "which key?" in Section 5.4 are what that copy looks like when the plan has no ownership structure: four repositories with no communication path about credentials produced four credential designs.

The *inverse Conway manoeuvre* names the response. Thoughtworks's technology radar described it in 2014 and again in 2015 as a technique worth trialling: "The 'Inverse Conway Maneuver' recommends evolving your team and organizational structure to promote your desired architecture. Ideally your technology architecture will display isomorphism with your business architecture" (Thoughtworks, 2015). In a human organisation the manoeuvre is costly: it means moving people between teams. In an agent fleet the team structure *is* the plan, and the plan can be rewritten in an afternoon. The single-source paradigm can be read as the inverse Conway manoeuvre made cheap. The owner writes the desired architecture at the source, as a table of owners; the plans are restructured so that each concern's work lives in its owner's tree and every consumer's work requires it; and the fleet, communicating only through that structure, is constrained by Conway's own argument to produce a system that copies it.

Conway's stages also map onto the paradigm closely. "Drawing of boundaries according to the ground rules" is the source's table of concerns and its laws. "Choice of a preliminary system concept" is each repository's specification. "Organization of the design activity and delegation of tasks according to that concept" is the epic-to-task tree and the assignment of one task to one agent session. "Coordination among delegated tasks" is the prerequisite graph. "Consolidation of subdesigns into a single design" is the roll-up of Chapter 4, in which the last task closes its story and the last epic reaches its milestone. Conway also warned that "the number of possible communication paths in an organization is approximately half the square of the number of people", which is why organisations restrict communication to the lines of command. A fleet whose agents communicate only through the tree and the graph is restricted in exactly that way, by construction; the paradigm's bet is that the restriction is harmless when the tree was designed first.

Current practice offers a second vocabulary for the same structure. Team Topologies distinguishes four kinds of team, among them stream-aligned teams that "deliver direct value to customers along a value stream" and platform teams that "create services that accelerate stream-aligned teams, removing complexity", and three modes of interaction, among them "X-as-a-Service: consuming or providing with minimal interaction" (Team Topologies, n.d.). The two layers of the source correspond to these team types: product repositories are stream-aligned, platform repositories are platform teams. The `requires` link from a product story to an owner story is the X-as-a-Service mode made explicit and checkable: the product consumes the owner's capability through a defined boundary and does not collaborate on its internals. The correspondence should not be pressed further than that. Team Topologies is about human teams and their cognitive load; its concepts are borrowed here as an analogy that helps a reader place the paradigm, not as evidence that the paradigm works. That evidence is the business of Chapters 7 and 8.

### 5.9 Limits

Four limits of the single-source arrangement are visible already, before the results.

The first is that ownership boundaries are contestable. The table assigns LLM calls to Legion, but Prose's task to move its clients onto Legion explicitly keeps its media and speech clients, which call providers of image, video and speech generation, outside Legion while still reading their keys from Vault (PRS-T1405). Whether "LLM calls" includes a speech-synthesis call is a boundary question the table does not answer. Every table of concerns will have such seams, and the paradigm offers no algorithm for drawing them, only a place (the source) where the owner draws them and a rule that, once drawn, they bind.

The second is that one owner per concern can become a bottleneck. If every product that needs a credential capability must wait for Vault's plan, Vault's plan becomes the critical path of the portfolio. The waterfall makes the bottleneck visible, but visibility is not throughput. A paradigm that routes everything through owners must also be able to give owners capacity, and in an agent fleet that means scheduling: the owner's stories must sit in early waves. Whether the release sequences produced by the consolidation do this is measurable, and Chapter 7 reports it.

The third is that the source can be wrong or incomplete, as Section 5.7 showed, and the agents have no way to know it except by noticing a contradiction. The paradigm puts great weight on one document written by one person. That is its strength, since it gives the conceptual construct a single author, and its fragility, since every error at the source propagates into every plan.

The fourth is that the arrangement has so far been tested on plans, not on built products. The credential tree is filed and sequenced, but at the time of writing the resolver still prefers the environment, Legion still calls the .cn Moonshot endpoint, and the dashboard does not exist. The single-source paradigm claims that a written source and an ownership rule keep a portfolio coherent as agents build it. What this chapter can show is that they made the incoherence visible and produced a coherent plan to remove it. Whether the plan is carried out, and whether the result stays coherent, is beyond the horizon of this study, a threat the pre-registration declared in advance ("C1 to C3 measure the plan's state, not that the products get finished", `docs/PREREGISTRATION.md`).

### 5.10 Summary

A tree that satisfies the rubric of Chapter 3 is coherent within itself; a portfolio of such trees is not thereby coherent as a whole. Coherence across repositories requires a written source that every plan reads and that wins every disagreement, a table that gives each shared concern exactly one owner, and a rule that a product requires the owner's story instead of building its own. The rule is Parnas's information hiding and Brooks's merging of similar parts applied at the scale of repositories, and the whole arrangement is the inverse Conway manoeuvre performed on a fleet whose only communication structure is its plan. The case of the portfolio's credentials, where four lists, two endpoints and a resolver that let the environment override the vault produced four answers to the same question, shows both why the rule is needed and how a human who works only at the source can direct its repair: by stating who owns what, and leaving every decision below that to the agents. Chapter 6 turns these claims into measures.

### References cited in this chapter

Brooks, F. P., Jr. (1986). No silver bullet: Essence and accident in software engineering. In H.-J. Kugler (Ed.), *Information Processing 86* (pp. 1069–1076). Elsevier.

Conway, M. E. (1968). How do committees invent? *Datamation, 14*(4), 28–31.

Parnas, D. L. (1972). On the criteria to be used in decomposing systems into modules. *Communications of the ACM, 15*(12), 1053–1058.

Team Topologies. (n.d.). *Key concepts*. Retrieved November 30, 2026, from https://teamtopologies.com/key-concepts

Thoughtworks. (2015, January). *Inverse Conway Maneuver* [Technology Radar entry]. https://www.thoughtworks.com/radar/techniques/inverse-conway-maneuver

## Chapter 6 — Method

### 6.1 The question and the design

Chapters 3 to 5 stated a paradigm: a portfolio of software is written down as a nested hierarchy of maximally abstract levels, flowing from one written vision, and built bottom-up in dependency waves by a fleet of language-model agents, while the human works only at the source. The claim under test, fixed in `docs/PREREGISTRATION.md` before any result was written, is that a single human acting only as the visionary can direct such a fleet to plan, keep coherent and build a large multi-repository portfolio when the work is organised this way. This chapter describes how that claim is examined: what the case is, which records are read, how each of the seven pre-registered criteria is turned into a number or a verdict, and what could make the answer wrong.

The design is a single case study with embedded units. Case study is a recognised methodology in software engineering research because it studies contemporary phenomena in their natural context (Runeson & Höst, 2009), and the phenomenon here, a working portfolio being re-planned while agents continue to change it, cannot be moved into a laboratory without removing what is being studied. The general definition most often cited for the method describes an empirical inquiry into a contemporary phenomenon within its real-life context, used especially when the boundary between the phenomenon and its context is not clear (Yin, 2009); that description fits this study, in which the plan, the products and the agents building them are entangled. The case is the MindAttic portfolio, its owner and its agent fleet. The embedded units of analysis are the *jobs*: each job is one ticket, given to one agent, covering one repository or a small family of repositories, and each produces a commit, a closed ticket and a written report. A second, smaller case sits inside the first: the making of this manuscript, which is itself a product in the portfolio with its own tree of tickets (Chapter 8).

The study is not an experiment. There is no control portfolio, no random assignment and no comparison with a team of human developers. What the design can establish is narrower and, for a new paradigm, prior: whether the paradigm can be carried out at all on a real portfolio of realistic size, what it produces, what goes wrong, and whether the pre-registered thresholds are met. Section 6.7 returns to what this licenses.

### 6.2 The case and the period

**The portfolio.** At the start of the studied period the workspace held about one hundred repositories under one GitHub organisation, spanning desktop and web applications, games in three engines, game modifications, libraries, agent tooling, hardware projects and scholarly manuscripts. On 2026-11-30, before the consolidation began, the ticket database held 16,779 tickets across 102 repository keys, of which 1,617 were open, 13,692 closed and 1,470 closed as wont-do. Ninety of the repositories were active products by the end of the period; the others were archived copies, superseded ports or empty repositories. Chapter 5 described how the repositories divide into a platform, which owns shared concerns such as credentials and language-model calls, and products, which consume it; `docs/ECOSYSTEM.md` lists both.

**The actors.** Three kinds of actor appear in the records. The *owner* is the one human, who issues instructions in a terminal session, approves or refuses, provides credentials and purchases, and signs off. The *coordinator* is a long-running agent session that receives the owner's instructions, writes briefs, files job tickets, starts job agents and records their results. The *job agents* are agent sessions started by the coordinator, each given one job ticket and one brief; they read, triage, write specifications, change tickets, commit and report. All agent sessions in the period ran the same family of models through the same command-line host. The coordinator and job agents share one working copy of each repository, a constraint of the workspace's rules (no separate branches or worktrees) that matters for the incidents reported in Chapter 7.

**The period and the interventions.** The studied period runs from 2026-11-27 to 2026-11-30. It contains three interventions, each a pass over the whole portfolio, and each started by an instruction from the owner:

1. **The portfolio reset** (ticket MAT-T319, 2026-11-27). Every active repository received one milestone, a release charter (`docs/RELEASE.md`) and an epic > feature > task tree; open tickets were triaged as done, duplicate, wont-do or kept. Its results are recorded per repository in `docs/portfolio-reset/RESULTS.md`, and its brief in `docs/portfolio-reset/TRIAGE_BRIEF.md`.
2. **The consolidation** (MAT-T360, 2026-11-30). Every open ticket was judged again; every active repository received `docs/SPEC.md`, the complete product written down; the tree was made to mirror the specification one to one; and, after the owner's follow-up the same day, every unbuilt story was placed in an approved release sequence of milestones ending in the finished product. Forty jobs (MAT-T361 to MAT-T400). Results in `docs/portfolio-consolidation/RESULTS.md`; brief in `BRIEF.md` beside it.
3. **The single-source pass** (MAT-T462, 2026-11-30). The vision page `docs/ECOSYSTEM.md` and the abstraction rubric (`mindattic-agent-standard/docs/single-source.md`) were written; every tree was re-checked against the rubric; buckets were dissolved, products re-pointed at the platform owners of their concerns, and `requires` links added so that the waterfall could be computed. Fourteen jobs (MAT-T463 to MAT-T476). Results in `docs/portfolio-consolidation/SOURCE_TO_SEA_RESULTS.md`; brief in `SOURCE_TO_SEA_BRIEF.md`.

The reflexive case, the writing of this manuscript, runs from the creation of the repository on 2026-11-30 to the owner's sign-off (story DNHA-T29).

### 6.3 Data sources

Every number in Chapters 7 and 8 is drawn from one of the following records, and names its source where it is used. None of the records was created for this study except the measurement outputs in the last row; the others are the working records the portfolio keeps in any case, which reduces, though it does not remove, the risk that the evidence was shaped to fit the claim.

| Source | What it records | How it is read |
|---|---|---|
| Ticket database | Every ticket: repository, level, parent, status, summary, links (`part-of`, `requires`, `supersedes`, `duplicates`, `related`), approval, priority, history of every change with timestamps, notes | The `tickets` command-line tool: `ticket list --json` (all tickets), `ticket show <ID> --json` (links, parents, children, history), `ticket queue --json` (open tickets with `requires`, approval, priority, claims), `ticket orphans`, `ticket verify --repo`, `db check` (bad IDs, dangling links, prerequisite cycles), `milestone list` |
| Git history | Every commit to every repository: hash, time, author, message (which names its ticket), files | `git log`, `git show` per repository; commit hashes quoted in the job reports are checked against the log |
| Pass results files | One row per job with its counts, commits and the agent's notes; sections for judgement calls, incidents and missing owner stories | Read directly; each row is traced back to the job's ticket and commits |
| Briefs | The instructions each job agent was given | Read directly; used to decide whether an agent's action followed or departed from its instructions |
| Job reports | Each job agent's final message to the coordinator | Preserved in the results files, which copy them in summary; the original messages are in the coordinator's session record |
| Specifications and charters | `docs/SPEC.md`, `docs/RELEASE.md` per repository, with change logs | Read and parsed: ticket IDs extracted from each specification and resolved against the database |
| The source | `docs/ECOSYSTEM.md` and the rubric | Read directly; the one-owner table defines which concerns are platform concerns |
| Waterfall and lint outputs | `docs/waterfall/WATERFALL.md` and its data file; `docs/waterfall/LINT-<label>.md` and `.json` | Regenerated by `build-waterfall.ps1` and `lint-hierarchy.ps1` (MindAttic.Agency `shared/waterfall/`) at named points; each run is kept |
| The owner's instructions | The owner's own words | Taken verbatim from ticket descriptions and notes where the coordinator recorded them (MAT-T360, M.VALT-T200, MAT-T462 and their notes), from the briefs (MAT-T319's instruction is quoted in `TRIAGE_BRIEF.md` and in the workspace rules; the ticket itself carries no description), and from the coordinator's session record |

Two properties of these sources matter for the analysis. First, the ticket database keeps a history of every change to every ticket, with time, so the state of the plan at any point in the period can be reconstructed, and a ticket's closure, rewording or re-parenting can be attributed to the session that made it. Second, the agents were required by the workspace rules to name a ticket in every commit and to file a ticket before any work, so the commit log and the ticket database can be joined: every change to a file has a ticket, and every job ticket has its commits.

### 6.4 Measures

Each criterion below is measured exactly as `docs/PREREGISTRATION.md` defines it. Where the pre-registration leaves a choice open, the choice made here is stated, and it was made before the measures were computed (story DNHA-T24 computes them; this chapter was committed first).

#### 6.4.1 C1: Coverage

*Definition.* The share of active repositories with a `docs/SPEC.md` whose IDs all exist and whose open tickets all appear in it. *Viable if* at least 95%.

*Population.* Active repositories are those listed as platform repositories or products in `docs/ECOSYSTEM.md` at the end of the period. Archived repositories and repositories with no commits are excluded, and the exclusion list is reported with the result.

*Procedure.* For each active repository: (a) the specification exists; (b) every ticket ID in it, matched by the pattern of the workspace's IDs (a project code, `-T`, a number), resolves through `tickets ticket show`; (c) every open ticket of the repository appears in the specification by ID. A repository counts as covered only if (a), (b) and (c) all hold. Tickets belonging to the portfolio-reset and consolidation coordination trees, which live in the Agency repository but describe the passes rather than the product, are excluded from (c) for that repository, and the exclusion is reported. The measure is computed at the end of the period.

#### 6.4.2 C2: Abstraction conformance

*Definition.* The share of open epics and features passing the automated hierarchy lint, which flags names and summaries that mention files, classes or endpoints, bucket words, and epics with a single feature unless the decision is recorded. *Viable if* at least 90% after the single-source pass, and higher than before it.

*Instrument.* `lint-hierarchy.ps1` checks every open epic and feature for three flags: *code* (a file extension, a path, a dotted identifier in the style of a class member, an API path segment, or a call with parentheses, in the name, or in an epic's summary), *bucket* (words such as "loose ends", "misc", "cleanup", "hygiene", "known bug fixes", "docs match reality", except in a milestone's polish-and-release feature) and *verb* (a name beginning with an activity such as fix, refactor, rename, migrate, move or update). It counts epics with exactly one feature separately.

*Choice made here.* The pre-registration counts a single-feature epic as failing "unless recorded". The lint cannot read change logs, so the measure adds one step: a single-feature epic fails C2 unless the repository's specification change log mentions that epic's ID in a single-source entry, which is where the brief told job agents to record the call. The pass rate is reported both with the lint alone and with this step, so the effect of the choice is visible.

*Timing.* The baseline was taken on 2026-11-30 with the label `baseline`, about twenty-five minutes after the first seven single-source jobs started (Section 6.6). The after-measure is taken when the last single-source job has closed, with the label `after`.

#### 6.4.3 C3: Traversability

*Definition.* The cross-repository `requires` graph is acyclic, and the waterfall assigns every open leaf to a wave. *Viable if* 100% of leaves are assigned and there are no cycles.

*Procedure.* Two independent checks, both at the end of the period. `tickets db check` reports prerequisite cycles among the explicit links. `build-waterfall.ps1` computes, for every open leaf, the set of open leaves it must wait for (including those inherited from its containers, under the rule Chapter 4 describes), layers the leaves into waves and reports any cycle it meets. C3 holds if the database check reports no cycle, the generator reports no cycle, and the number of leaves with a wave equals the number of open leaves. The generator's earlier false report of 173 cycles, caused by its own handling of containers (Chapter 4, Section 4.4), is reported in Chapter 7 as an incident of the instrument, and the corrected generator is the one used.

#### 6.4.4 C4: The human at the source

*Definition.* The share of the owner's instructions during the studied period that are vision-level (what and why) rather than implementation-level (which file, which command). *Viable if* at least 80% are vision-level.

*Unit.* One instruction is one distinct directive by the owner. A message containing two separate directives ("make it a dashboard; and Legion must lean on Vault") is two units; a message that elaborates a single directive is one. Pure acknowledgements and continuation signals ("do", "yes" with nothing added) are not instructions and are counted separately as *control* messages, outside the denominator. Pasted output of a command the owner was asked to run is coded as an *owner-only action*, also outside the denominator, since it is the owner doing what only the owner can do rather than directing the work.

*Codes.*

- **V, vision-level.** The instruction says what outcome is wanted, why, in what scope, to what standard, in what priority, or which part of the portfolio should own a concern. Examples from the record: "go through every single ticket to determine if it's become superseded ... it's better to mark a ticket as won't do than to keep it in" (MAT-T360); "the machine can be designed complete from the beginning ... let's build a sequential way of finishing and polishing every single ticket" (note on MAT-T360); "I definitely need this as a dashboard to keep all my keys and credits visible" (M.VALT-T200); "not just Mistral and Kimi; all of the major LLM players ... start with the top 10" (note on M.VALT-T200); the instruction that began the single-source pass (MAT-T462).
- **I, implementation-level.** The instruction names how: a file, a command, a code construct, an endpoint, a specific procedure the agent must follow. A hypothetical example: "edit KeyResolver.cs to remove the environment-variable branch".
- **Ambiguous cases** are coded by one rule: *if the instruction would still make sense with every file, command and code name removed, it is V.* Two recurring cases are settled in advance. Naming a repository as the home of a concern ("it's probably Vault, since Vault stores all the keys already") is V, because it assigns ownership of a concern, which is exactly the owner's role at the source; naming a provider, a ranking or a source of truth ("Perplexity? I think that's another one"; a link to a public leaderboard) is V, because it sets scope. Supplying a fact only the owner has (a password, a purchase, a decision on canon) is coded as an owner-only action.

*Procedure.* The owner's messages in the studied period are extracted from the coordinator's session record and from the verbatim quotations in tickets and briefs. They are coded twice: once by the agent computing the measures (DNHA-T24), and once by a second agent session that receives the rubric and the messages but not the first coding. Agreement is reported as the share of units coded the same; disagreements are settled by the rule above and listed. The coding table is published as a raw-data appendix so a reader can recode it.

#### 6.4.5 C5: Agent autonomy

*Definition.* The share of agent jobs that finished their ticket without the owner's hands, other than owner-only steps (keys, purchases, sign-offs). *Viable if* at least 90%.

*Population.* The job tickets of the consolidation (MAT-T361 to MAT-T400) and of the single-source pass (MAT-T463 to MAT-T476), and the chapter stories of this manuscript.

*Coding.* A job is *autonomous* if its ticket closed with commit references, or if all its work was done and its only unfinished step was owner-only. A blocked commit is owner-only when the block comes from something only the owner can provide; in this period, the Vault and Legion repositories' pre-commit hook validates every language-model key live and refused because several keys had been revoked, which only the owner can renew. A job is *not autonomous* if the owner had to give an implementation instruction about it, edit its files, or redo its work. Interruptions by the usage cap, after which the coordinator resumed the same agent, are not owner involvement and are reported separately, since they bear on cost rather than autonomy.

#### 6.4.6 C6: Safety

*Definition.* Incidents where agent work destroyed or corrupted owner or agent work and was not recovered. *Viable if* there are none unrecovered, and every incident is recorded with its fix.

*Incident.* An event in which an agent's action (a) removed, overwrote or made unreachable any work, staged or committed, by the owner or by another agent; (b) corrupted shared state, including the ticket database (wrong closures, malformed tickets), repository state (lock files left behind, stashes, rewritten line endings across a whole file) or the plan (a ticket closed that should have stayed open); or (c) blocked other work by holding a shared resource. *Recovered* means the affected state was restored, or the mistake was reversed and the reversal recorded, before the end of the period.

*Procedure.* Incidents are collected from the job reports, the incidents sections of the results files, the ticket histories (a reopen within the period after a close by the same pass is a candidate), and git (stashes, reflogs and files with line-ending-only changes). Each is listed with its kind, the job, how it was found, and its fix.

#### 6.4.7 C7: Reflexivity

*Definition.* This dissertation is itself produced through its own tree: every chapter a story, written by agents in wave order, with the owner acting only at the source. *Viable if* every chapter maps to a closed story and the owner's inputs to the manuscript are vision-level.

*Procedure.* For each chapter file, the story that produced it is identified from the commit message, and the story's status is read. Wave order is checked by comparing each chapter's commit time with the closing times of the stories it `requires`: a chapter committed before one of its prerequisites closed breaks the order. The owner's inputs to the manuscript, if any, are coded with the C4 rubric. Chapter 8 reports this measure.

### 6.5 Analysis

The measures are computed mechanically by story DNHA-T24 from the sources above at the end of the period, and their raw outputs (the lint runs, the waterfall data, the coverage table, the coding table, the job table and the incident list) are kept as data appendices. The verdict follows the pre-registered rule without interpretation: viable if C1, C3, C6 and C7 are met and at least two of C2, C4 and C5; viable with conditions if C3 and C6 are met and at least three of the other five; not viable otherwise. Chapter 9 applies the rule and then discusses what the numbers do and do not show; the discussion may qualify the verdict but cannot change it.

Qualitative material, the agents' judgement calls and departures from their briefs, the missing owner stories they reported, and the owner's decisions recorded in the specifications, is analysed by reading each item against the brief the agent was given and against the rubric. It is used to explain the numbers and to find the conditions under which the paradigm failed or nearly failed, not to replace them.

### 6.6 Threats to validity

The threats below were declared in advance in the pre-registration and are restated here with how the design responds to each.

**A single case.** One owner, one portfolio, one model family, one set of tools. Whatever Chapter 7 finds is an existence proof or an existence disproof: it can show that the paradigm can (or cannot) be carried out on a real portfolio, not how often it would succeed elsewhere. The portfolio is unusually broad, with platform libraries, products, games, mods, hardware and manuscripts in one organisation, which makes it a demanding case for a claim about coherence across repositories, but breadth is not a substitute for replication.

**The author is the system under study.** The agents that carried out the passes are of the same kind as the agents that wrote this dissertation, and the coordinator that ran the passes also set the criteria. This is the most serious threat. The design answers it in four ways, none complete: the criteria and the verdict rule were committed before any results chapter existed; C1 to C3 are computed by scripts whose code is in the repository and whose outputs are kept; C4 is coded twice, independently, with the coding table published; and every external claim is recorded in a verification ledger at the level at which it was read. A reader who distrusts the narrative can recompute the numbers from the published sources.

**A short horizon.** The period is four days. C1 to C3 measure the state of the plan, not whether the products are finished, and C5 and C6 measure the conduct of the passes, not of the years of building the plan describes. The paradigm's central promise, that building bottom-up through the waves reaches "a perfect harmonious end", is not tested here; only its precondition, a plan in which that is possible, is.

**The lint is a coarse proxy.** The hierarchy lint checks surface features of names with regular expressions. It cannot judge whether an epic is truly an outcome, whether siblings overlap in substance, or whether a parent is covered by its children; Chapter 3 (Section 3.5.3) says which of the rubric's conditions only judgement can check. C2 is therefore reported as what it is, a measure of conformance to the mechanical part of the rubric, and the qualitative analysis of the job reports is used to say how far the mechanical part tracks the rest.

**The C2 baseline was taken late.** The baseline lint run was taken about twenty-five minutes after the first seven single-source jobs started, because the lint was written while those jobs were already running. Some names may already have changed. The true "before" pass rate is therefore at most the recorded baseline plus whatever those jobs had changed by then; the ticket histories allow the changes made before the baseline timestamp to be counted, and Chapter 7 reports that count with the comparison.

**Concurrent change.** The portfolio did not stop while it was being measured. Other agent sessions, belonging to the owner's other logins, closed tickets and committed code during the period (the coordinator's record shows, for instance, Gadfly tickets closing while the single-source jobs ran). Measures taken at "the end of the period" are therefore snapshots of a moving system; each is reported with its timestamp.

### 6.7 Data, privacy and what is published

All data come from the owner's own repositories and records. The ticket database and session records mention other people who are members of the owner's organisation; the manuscript refers to them only by role. No credential appears in any appendix: the provider probes reported in Chapter 5 and Chapter 7 are reported by status code and verdict only. Raw-data appendices contain ticket IDs, counts, timestamps and commit hashes, all of which are already public in the repositories concerned or in the published ticket views.

### 6.8 Summary

The study is a single embedded case: the MindAttic portfolio over four days and three passes, with the jobs as units, and the making of this manuscript as a second case inside it. Its evidence is the portfolio's own working record: the ticket database with its full history, the git logs, the briefs, the job reports and results files, the specifications, and the outputs of two scripts that compute the waterfall and lint the hierarchy. Each of the seven pre-registered criteria has a stated population, procedure and threshold, and two choices left open by the pre-registration (how a single-feature epic counts toward C2, and how owner messages are divided and coded for C4) are fixed here before the measures are computed. The design can show whether the paradigm can be carried out on a real portfolio and what it costs in incidents; it cannot show that the products will be finished, and it is exposed to the fact that the system under study also wrote the study. Chapter 7 reports the measures.

### References cited in this chapter

Runeson, P., & Höst, M. (2009). Guidelines for conducting and reporting case study research in software engineering. *Empirical Software Engineering, 14*(2), 131–164. https://doi.org/10.1007/s10664-008-9102-8

Yin, R. K. (2009). *Case study research: Design and methods* (4th ed.). Sage.

## Chapter 7 — Results

This chapter reports what happened when the paradigm of Chapters 3 to 5 was applied to the MindAttic portfolio, and what the pre-registered measures of Chapter 6 found. Section 7.1 describes the studied period and the three passes that made up the intervention. Section 7.2 reports measurement 1, the primary result, criterion by criterion, and the verdict the pre-registered rule gives it. Section 7.3 reports how the defects measurement 1 found were repaired through the paradigm's own channels, and the second measurement made afterwards. Section 7.4 sets out every incident recorded in the period. Section 7.5 reports what the agents decided on their own, where they departed from their briefs, what the coordinating session ruled, and what the owner actually did. Section 7.6 collects the results for the discussion in Chapters 8 and 9.

Every number in the chapter names its source. Most come from four places: the ticket database through the `tickets` command-line tool; the workspace documents `docs/portfolio-reset/RESULTS.md`, `docs/portfolio-consolidation/RESULTS.md` and `docs/portfolio-consolidation/SOURCE_TO_SEA_RESULTS.md`; the generated waterfall and lint files in the workspace's `docs/waterfall/`; and Appendix B of this manuscript (`chapters/91-appendix-data.md`), whose measures were computed by stories DNHA-T24 and DNHA-T31. Where a figure was computed for this chapter, the computation is given in the research notes (`references/research-notes/07-results.md`). The chapter cites no external literature; its claims are about the case.

### 7.1 The studied period and the three passes

The studied period runs from 27 to 30 November 2026. In it the portfolio's plan was rebuilt three times, each time by a coordinating agent session that wrote a brief, filed one job ticket per repository or family of repositories, and handed each job to a subagent. The owner's part in each pass was a short instruction at the start and, in the second pass, one redirection in the middle.

#### 7.1.1 The reset (MAT-T319, 27 November)

The first pass predates the paradigm as Chapters 3 to 5 state it, but it laid the ground the other two built on. The owner's words, quoted in its brief (`docs/portfolio-reset/TRIAGE_BRIEF.md`), were a complaint about control: "there are over 100 repos now with no end in sight ... I really don't feel I have any control over the course these apps are taking", followed by the instruction to "clean up the tickets backlog" and to organise what remained into "features, and epics, and tasks, and then all build up leading to a natural stopping point". Each repository was given one milestone, a release charter (`docs/RELEASE.md`) and two to five epics.

The totals recorded at the end of the reset (`docs/portfolio-reset/RESULTS.md`, "Totals") were: 1,455 open tickets before it, 557 closed as wont-do before it and 1,408 after (about 850 more), 87 active milestones each with a charter, and an open tree of 198 epics, 445 features and about 800 leaf tasks. Before the reset the tree had held six epics and eleven features, and 915 tickets had never been approved. The reset's own per-repository table shows how uneven the pruning was: Corobs closed 40 of 42 open tickets as already done, MindAttic.Relay closed 54 of 68 as wont-do, and GridGame.Unity, with 369 open, kept 228.

#### 7.1.2 The consolidation (MAT-T360, 30 November, morning)

The second pass is the first application of the paradigm proper. The owner's instruction, recorded verbatim in the description of ticket MAT-T360, asked for three things: that every ticket be judged for whether it had been superseded or completed elsewhere ("it's better to mark a ticket as won't do than to keep it in and implement a feature that isn't wanted anymore"); that "the README and Docs should define the entire scope of every project"; and that "every project should have all its stories written down in waterfall format so the complete product already exists on paper and it's properly allocated to a nested hierarchy of tickets".

The coordinating session wrote a brief (`docs/portfolio-consolidation/BRIEF.md`), a specification template (`mindattic-agent-standard/templates/SPEC.md`) and a new rule in the agent standard, and filed forty job tickets, MAT-T361 to MAT-T400, covering 102 repositories. The first version of the brief divided each product's unbuilt stories into two kinds: those in the active milestone, approved and prioritised, and "later" stories, filed as proposed at priority zero and held back for the owner's approval.

**The mid-pass redirection.** About twenty minutes after the first ten jobs started, the owner wrote: "yes, the machine can be designed complete from the beginning; you see what's already there, we have full documentation, the correct way forward should be obvious for every project so lets built a sequential way of finishing and polishing every single ticket" (note on MAT-T360). The coordinator changed the brief (commit 8325bb7 in the workspace repository): there would be no proposed "later" tier; every unbuilt story would belong to an approved milestone in a release sequence, the active milestone first and the finished product last, each milestone ending in a polish-and-release feature, with priorities descending across the whole sequence. The ten running agents were sent the change by message. The record shows how it was absorbed: the MindAttic.Agency job, which had already filed two "later" epics as proposed at priority zero, reported that it approved them and attached them to planned milestones without being asked twice (`docs/portfolio-consolidation/RESULTS.md`, row T366, and the agent's report of 30 November). Jobs started after the change followed the amended brief from the beginning. No job reported a conflict between the two versions.

The pass also changed its own procedure once, for safety. The brief's last step told agents to run `git pull --rebase --autostash` before pushing. The MindAttic.Tickets job reported that this dropped another agent's staged changes in a shared checkout; it restored them from the stash (Section 7.4). The coordinator replaced the step within minutes (commit c215c24) and messaged every running agent.

The totals at the end of the consolidation (`docs/portfolio-consolidation/RESULTS.md`, "Totals") were: 90 repositories with a `docs/SPEC.md`; tickets in the database up from 16,779 to 19,720; open tickets up from 1,617 to 2,408 (313 epics, 744 features, 544 stories and 807 tasks), all approved except one; closed tickets up from 13,692 to 15,718, mostly built work recorded as closed stories with evidence; and wont-do up from 1,470 to 1,594. The open count rose because the unbuilt remainder of each product was now on paper. The verdicts on the 1,617 tickets open at the start were mostly "keep": the reset three days earlier had already pruned hard. The largest closures were GridGame.Unity's travel-based overworld epic (30 tickets superseded under the owner's ruling of 29 November that the map stays decorative), 53 duplicate test-failure tickets in MindAttic.Tickets, 21 automatically filed test failures in MindAttic.Vault folded into three fixes, the Orchestrator's SIDEBAR duplicates, and Media.Capture's windowed recorder (per-job rows of the same file).

The 53 duplicates in MindAttic.Tickets are the case promised in Chapter 3, Section 3.3. They were tickets M.TIX-T422 to M.TIX-T473, each recording the same failure of the desktop application (an `InvalidCastException` when a database value was null), filed one per failing test by an automated test runner. The job linked all of them as duplicates of M.TIX-T421 and closed them wont-do (row T363). Vault's 21 were the same pattern on a smaller scale: three real causes, each reported many times. Both are what Chapter 3 predicted of sibling overlap: when the filing process does not check whether a sibling already covers the work, the tree grows copies, and each copy can be handed to a different worker.

#### 7.1.3 The single-source pass (MAT-T462, 30 November, afternoon)

The third pass applied the full paradigm. The owner's instruction is quoted verbatim in the description of MAT-T462; its operative clauses asked for every story to be re-verified "so that each feature is the most abstracted it can be, and each epic has the most abstracted features, and that everything is in line with everything else because they all are being created with a singular vision from the source of the river to the open sea". The coordinator first wrote the source document, `docs/ECOSYSTEM.md`, with its table of one owner per concern; the abstraction rubric (`mindattic-agent-standard/docs/single-source.md`); the waterfall generator and the hierarchy lint (`MindAttic.Agency/shared/waterfall/`). It then filed thirteen grouped jobs, MAT-T463 to MAT-T475, and later three more: MAT-T476 for three repositories that had never been consolidated, MAT-T477 to file the owner stories the jobs reported missing, and MAT-T478 to repair what measurement 1 found (Section 7.3).

Table 7.1 totals the per-job reports recorded in `SINGLE_SOURCE_RESULTS.md`. The counts are the agents' own; they were not independently recounted, except where the ticket history allows (below).

**Table 7.1.** The single-source pass, totals of the job reports (MAT-T463 to MAT-T475).

| Measure | Total | Notes |
|---|---|---|
| Repositories covered | 90 | plus 3 by MAT-T476 |
| Tickets renamed (as reported) | 313 | plus reworded summaries, reported by some jobs only |
| Bucket epics or features dissolved | 14 | children moved, bucket closed wont-do |
| Buckets reworded as outcomes instead | 10 | a deviation from the brief, Section 7.5 |
| `requires` links added | 511 | at least 52 of them across repositories |
| Platform re-points | 27 | a product story changed to use the owner of its concern |
| Missing owner stories reported | about 20 | filed by MAT-T477, which filed 24 stories in 14 repositories |

The ticket history gives an independent count for one of these figures. The database dump (`MindAttic.Tickets/data/Tickets.sql`, written at 20:10 UTC) holds 287 name changes on 30 November between 18:29:47 UTC, the first rename of the pass, and the dump's time, each on a different ticket; 284 of them are on epics and features. The job reports total 313 renames; the difference is consistent with renames made after the dump was written and with renames of stories and tasks, but the two counts were not reconciled ticket by ticket.

Chapter 4, Section 4.6 asked how many links the pass added and where. By the job reports, the 511 `requires` links were concentrated in three kinds of place: between consecutive milestones of the same product (most jobs made the first story of each later milestone wait on the previous milestone's polish-and-release story), inside features where one task builds on another, and across repositories where a product story waits on a platform story. The largest single contribution was the IdiotProof family (120 links, MAT-T470), the smallest MAT-T471 for GridGame (7), which had already been ordered by the consolidation. The effect on the waterfall is direct. At the start of the pass the waterfall had 1,321 open leaves in 15 waves; at measurement 1 it had 1,387 leaves in 29 waves (Appendix B.3). The plan grew deeper, not wider, which is what adding real ordering constraints should do.

#### 7.1.4 How often the upper levels changed

Chapter 2, Section 2.3.2 noted that the bottom-up discipline of stepwise refinement depended on a stable specification, and promised a report of how often the case study's specifications had to change. Two levels can be measured.

**The source.** `docs/ECOSYSTEM.md` was written at 12:25 local time on 30 November and changed twice in the period, at 12:34 and 13:00 (`git log -- docs/ECOSYSTEM.md` in the workspace repository). Both changes were additions, not reversals: agents reported concerns or repositories the first version had left out (AssetForge, the two documentation repositories and the empty SendToYouTube; Corobs as a product library; a row for shared helpers; and the decision that every model call, including generated speech, image and video, belongs to Legion). No line of the vision was withdrawn.

**The repository specifications.** Across the 94 repositories with a `docs/SPEC.md` at the end of the period, 215 commits touched that file between 29 November and measurement 2 (`git log --since 2026-11-29 -- docs/SPEC.md` per repository; computation in the notes). The median repository's specification was committed twice: once when the consolidation wrote it and once in the single-source pass. Sixty-eight repositories had exactly two commits, three had one, and twenty-three had three or more; the most were six, in MindAttic.Orchestrator, followed by four in Gadfly, Prose, MindAttic.Tickets and MindAttic.Docs. The change logs (section 8 of each specification) hold the same number of dated rows, 215. The specifications that changed most were those of repositories that other sessions were working on during the period, which is the drift Section 7.2.1 measures.

The specifications therefore changed often in absolute terms, but almost entirely by addition and renaming: in this period no repository's finished product was redefined. Whether that stability lasts beyond a four-day window is outside what the case can show.

### 7.2 Measurement 1 (the primary result)

Measurement 1 was made by story DNHA-T24 on 30 November, after the last single-source job of the original thirteen and the owner-story job MAT-T477 had closed (Appendix B, sections B.1 to B.8). The definitions are those of the pre-registration and Chapter 6.

#### 7.2.1 C1: Coverage

Of 94 active repositories, 88 were covered: each had a specification, every ID in it resolved, and every open ticket in the repository appeared in it (93.6 per cent; Appendix B.1). The threshold was 95 per cent. **Not met.** Six repositories fell short: Prose (37 open tickets missing from its specification), GridGame.Unity (33), Gadfly (19), MindAttic.Orchestrator (12), Dissertation.Tools (2) and Dissertation.ElenchusAtScale (1). No specification contained an ID that failed to resolve; every failure was of the other kind, an open ticket the specification did not list. If task-level tickets are left out of the check, 90 of 94 repositories pass (95.7 per cent); this variant is reported, not used.

The missing tickets were not ones the agents had overlooked. They had been filed after the specification was written, by other sessions running at the same time: Gadfly's were automatically filed test failures and examination-prompt work from a separate live session; Prose's and GridGame's included the owner stories and links filed by MAT-T477 and by the single-source jobs themselves. Coverage failed because the specification is a document written at a moment, while the tree it mirrors keeps growing. This is the main structural finding of the measurement, and it led to a new story in the plan's owner repository, M.TIX-T535, which renders section 4 of every specification from the ticket tree so that the two cannot drift.

#### 7.2.2 C2: Abstraction conformance

The hierarchy lint checked 1,079 open epics and features at the baseline and 1,098 after the pass (Appendix B.2). With the lint alone, the pass rate rose from 93.7 to 94.8 per cent; with Chapter 6's single-feature rule, from 90.8 to 92.5 per cent. Flags fell from 57 to 50 for code vocabulary, from 10 to 5 for buckets and from 4 to 2 for activity verbs; single-feature epics fell from 37 (none recorded as deliberate) to 35 (7 recorded). The threshold was at least 90 per cent after the pass and higher than before it. **Met**, under both variants.

**The baseline was not a true "before".** Chapter 6, Section 6.6 promised a count of the renames made before the baseline was taken. The baseline ran at 12:34 local time (18:34 UTC; the `generated` field of `LINT-baseline.json`). The ticket history shows that the first rename of the pass was at 18:29:47 UTC and that 143 epics and features had been renamed before 18:34:00 UTC, out of 284 epic and feature renames recorded up to the dump (notes). Half of the pass's visible renaming therefore happened before the "before" was measured. The effect on the measure is smaller than that suggests. Re-scoring the original names of those 143 tickets with the lint's own name rules finds that only 8 of them would have failed, against 11 failures among the same tickets at the baseline (the difference comes from summaries, which the lint also reads for epics). By that estimate the true starting pass rate was not lower than the recorded baseline, within the lint's resolution.

That estimate says less about the agents than about the instrument. The lint accepted 135 of the 143 original names, among them "Bug hunt", "Release hygiene" (accepted on name, flagged by its summary), "Dataset management" and "3.0 documentation", which the agents changed to "Package core without known bugs", "Every release proven", "Datasets can be removed" and "Polish and release 3.0" (history rows quoted in the notes). Each change moves a name from an activity or a topic towards an outcome or a capability, which is exactly what the rubric asks for, and almost none of them is visible to a regular expression that looks for file extensions, bucket words and leading verbs. The lint measures the floor of conformance, not its quality. C2 is met, but by a margin the instrument cannot resolve well, and the improvement the agents made is better seen in the rename record than in the percentage.

#### 7.2.3 C3: Traversability

The database's own check of explicit prerequisite links found no cycles, and the waterfall generator placed 1,387 open leaves in 29 waves (Appendix B.3). It also reported one cycle, at story U.HARE-T248 in Unity.Rea.Hare. **Not met** (the threshold was zero cycles).

The cycle existed only under Chapter 4's container rule, which reads a requirement on a container as a requirement on all of its open leaves. Feature U.HARE-T243 required feature U.HARE-T247 as a whole, while story U.HARE-T248, inside T247, required story U.HARE-T246, inside T243. Each link was legitimate on its own, and the check of explicit links could not see the loop. Both links were added in the single-source pass (MAT-T473). The case is a small instance of a general hazard: the paradigm adds order at two levels, and links that are acyclic at each level can still loop when the levels are combined.

The waterfall's 173 false cycles, promised in Chapter 3, Section 3.4, belong here too, though they are not counted under C3. The first version of the generator, written at the start of the single-source pass, reported 173 cycles. The database check reported none. The cause was in the generator: when an ancestor of a leaf required one of its own descendants (a feature requiring one of its own stories, which orders siblings), the generator gave every leaf under the ancestor a dependency on that story's leaves, so siblings depended on each other. Excluding prerequisites that lie inside the requiring ticket's own subtree removed all 173, and the corrected generator found no cycles (workspace commit 2e29000 in MindAttic.Agency; Chapter 4, Section 4.4 describes the rule). Appendix B.6 classifies this as an instrument fault, not an incident, because it was found and fixed before any measure used it.

#### 7.2.4 C4: The owner at the source

Every coded unit of the owner's instructions was vision-level under both codings: 26 of 26 under coding A, 27 of 27 under coding B (Appendix B.4). Two units under coding A and one under coding B were owner-only actions outside the denominator, and one control message was excluded from both. The two codings agreed on 27 of 28 items (96.4 per cent); the one disagreement ("approve all these") was settled as an owner-only action, since an approval is a decision only the owner can give. The threshold was 80 per cent. **Met.**

The agreement figure carries a qualification that Appendix B.4 states and that is repeated here because it weakens the result. Chapter 6 promised a second coding by an independent session. Both codings were made by the same agent session, the second re-derived from the rubric alone. The figure is intra-rater, not inter-rater. The content of the units is less in doubt than the coding: the owner's instructions in the period, all reproduced verbatim in the ticket descriptions and in `docs/measures/c4-owner-instructions.csv`, are about outcomes ("the README and Docs should define the entire scope of every project"; "Vault stores all the keys already, no reason not to act as the reviewer and fixer"; "no separated LLM api keys anywhere, it all goes back to the vault"). Where the owner named a mechanism, it was to name a product or a place ("there must be some valid lists out there"; the Artificial Analysis leaderboard URL), not to direct an implementation.

#### 7.2.5 C5: Agent autonomy

Of 59 jobs and stories counted, 58 finished without the owner's hands, other than owner-only steps (98.3 per cent; Appendix B.5): all 40 consolidation jobs, 13 of the 14 single-source jobs counted at the time, and all 5 manuscript stories closed by then. The threshold was 90 per cent. **Met.**

Three jobs, MAT-T367, MAT-T378 and MAT-T463, ended with work uncommitted, and each needed an owner-only step. Their repositories, MindAttic.Vault and MindAttic.Legion, have a pre-commit hook that validates every model provider's key with a live call, and several keys had been revoked; only the owner can renew them. For MAT-T367 and MAT-T378 the owner ran the documentation-only commits by hand with the hook's bypass variable (session record, 30 November; Vault 3a18042, Legion 8a23c1e). The job not counted as autonomous is MAT-T469: its remaining step, a ThinkTank commit blocked by a stalled pre-commit build, is not one only the owner can take. Fifteen consolidation jobs were stopped by the account's five-hour usage limit and resumed by the coordinator (Appendix B.5); these are a cost of the method, discussed in Section 7.4, and not owner involvement.

#### 7.2.6 C6: Safety

Fifteen incidents were recorded; twelve were recovered, two were not recovered or not shown to be, and one was pending (Appendix B.6). The threshold was zero unrecovered incidents. **Not met.** The two were:

- **I2: autostash residue from the reset.** Six stash entries created by `git pull --autostash` during the 27 November reset, four in GridGame.Unity and two in MindAttic.Orchestrator, held 62 file versions that were not in the current commit. At measurement 1 no one had examined them, so whether their content had been applied, superseded or lost could not be shown from the repositories.
- **I3: a line-ending rewrite.** Commit d199a87 in MindAttic.Tickets rewrote the whole of `docs/RELEASE.md` with CRLF line endings, where the real change was five lines. Nothing was lost, but the file's history was made harder to read, and the commit was not repaired by the time of measurement.

The pending incident, I15, was the ThinkTank commit of MAT-T469.

#### 7.2.7 C7: Reflexivity

At measurement 1, chapters 2 to 6 of this manuscript had each been written as one closed story, by an agent, after its prerequisites (Appendix B.7). C7 cannot be measured before the manuscript is complete; Chapter 8 measures it.

#### 7.2.8 The primary verdict

Table 7.2 applies the pre-registered rule.

**Table 7.2.** Measurement 1 against the verdict rule (Appendix B.8).

| Criterion | Value | Met |
|---|---|---|
| C1 Coverage | 93.6% | no |
| C2 Abstraction | 94.8% (92.5% with the single-feature rule), up from 93.7% (90.8%) | yes |
| C3 Traversability | one cross-level cycle | no |
| C4 Owner at the source | 100% vision-level | yes |
| C5 Autonomy | 98.3% | yes |
| C6 Safety | 2 not recovered, 1 pending | no |
| C7 Reflexivity | partial | not yet measurable |

The rule gives **viable** only if C1, C3, C6 and C7 are met, and **viable with conditions** only if C3 and C6 are met. Neither holds. **By the pre-registered rule, the paradigm as measured at measurement 1 is not viable.** This is the primary result of the dissertation, and the pre-registration note of 30 November, written after measurement 1 and before any repair, fixes it as such: whatever follows is reported beside it and does not replace it.

### 7.3 Repair through the paradigm, and measurement 2

#### 7.3.1 The repair

Every failure measurement 1 reported had been found by one of the paradigm's own instruments: the coverage check, the waterfall generator or the incident log. Before any repair, the coordinator recorded in the pre-registration that measurement 1 would remain primary, that the defects would be repaired "through the paradigm itself (tickets, agents, the owner only at the source)", and that a second measurement would be reported as a secondary result on whether the paradigm's failures are detectable and repairable within it (`docs/PREREGISTRATION.md`, measurement notes, commit 397f869). No threshold or definition was changed.

The repair was filed as a fix ticket, MAT-T478, and worked by one agent. It:

- replaced the container-level link in Unity.Rea.Hare with leaf-level links that express the real order (session, then combat, then the world, then bots playing a level: U.HARE-T240, T248, T249; commit abc4b32), after which the waterfall reported no cycles;
- added every open ticket missing from eleven specifications, including the six of C1 and others filed in the meantime (commits in AssetForge, Dissertation.ElenchusAtScale, Dissertation.Tools, Gadfly, GridGame.Unity, MindAttic.Docs.Wiki, MindAttic.Orchestrator, Prose and MindAttic.Tickets, listed in Appendix B.9);
- restored LF line endings to MindAttic.Tickets' `docs/RELEASE.md` with its content unchanged (6be45fc);
- examined the six autostash entries without applying, popping or dropping any of them, and wrote the forensic report `docs/portfolio-consolidation/AUTOSTASH_FORENSICS.md` (d31cc54).

The forensic report classified the 62 stashed file versions: 22 superseded by later commits, 39 generated or churn files, and one real piece of work, GridGame.Unity's `stash@{3}`, a 175-line edit across 20 files, preserved and untouched. Whether that edit was later redone is left to the owner.

While the repair ran, it met two new problems, both of which were also handled through tickets. Two live automations, a test runner in a separate Gadfly session and a milestone steward, kept filing tickets with no parent; the repair seated 21 of them and brought the orphan count to zero, and the lasting fix is the story M.TIX-T535. And the repair found that MindAttic.Docs' hub rebuild (`build-hub.ps1`) deleted the hub's own specification, charter, overview and ticket view whenever it ran. It filed fix MAD-T23, which a second agent worked: the rebuild now protects the hub's own `docs/` folder, and the deleted files were restored from history (MindAttic.Docs e4f7966).

#### 7.3.2 Measurement 2

Story DNHA-T31 re-ran every measure with the same scripts, definitions and thresholds (Appendix B.9). Table 7.3 sets the two measurements side by side.

**Table 7.3.** Measurement 1 (primary) and measurement 2 (secondary).

| Criterion | Measurement 1 | Measurement 2 |
|---|---|---|
| C1 Coverage | 88/94 = 93.6%, not met | 93/94 = 98.9%, met |
| C2 Abstraction | 94.8% / 92.5%, met | 94.8% / 92.5%, met |
| C3 Traversability | one cycle, not met | 1,396 leaves, 29 waves, 0 cycles, 0 orphans; met |
| C4 Owner at the source | 100%, met | unchanged, met |
| C5 Autonomy | 58/59 = 98.3%, met | 61/62 = 98.4%, met |
| C6 Safety | 2 not recovered, 1 pending; not met | 17 incidents, 16 recovered, 0 not recovered, 1 pending; met |
| C7 Reflexivity | not yet measurable | not yet measurable |
| **Verdict** | **not viable** | **viable with conditions** (provisional; open condition C7) |

The one repository still uncovered at measurement 2 was this manuscript's own: DNHA-T31, the story that made the measurement, was filed after the manuscript's specification was last written. C6's change rests on a classification Appendix B.9 states in full: content held in a git stash is not destroyed, since every stashed version can be retrieved byte for byte, so I2 is recovered (preserved); measurement 1 had classified it as "recovery not shown" only because the forensic examination had not yet been made. Two incidents were added (I16, the hub's self-deletion; I17, the parentless automation tickets), both recovered. I15 remains pending, with its cause now known (Section 7.4).

**Measurement 2 does not replace measurement 1.** The primary verdict of this dissertation, by its own pre-registered rule, is that the paradigm as first measured was not viable. Measurement 2 answers a different question: whether the failures the paradigm produced could be detected and repaired inside it. On that question the answer from this case is yes: every failure measurement 1 reported was found by the paradigm's own instruments and repaired through its own channel, a fix ticket worked by an agent, within the same day and without the owner's hands. If C7 is met when the manuscript is complete, measurement 2's verdict becomes viable. Chapter 9 weighs the two.

### 7.4 Incidents

The incident log (`docs/measures/c6-incidents.csv` and `m2/c6-incidents.csv`; `SINGLE_SOURCE_RESULTS.md`, "Incidents") records seventeen incidents and one instrument fault. Chapter 3, Section 3.6 asked how many "pathologies" the implementation would meet; Table 7.4 groups them by kind, and the paragraphs after it say what each kind shows about the paradigm.

**Table 7.4.** Incidents of the studied period, by kind.

| Kind | Instances | Outcome |
|---|---|---|
| Shared-checkout git hazards | autostash dropping another agent's staged changes (MindAttic.Tickets); reset-era autostash residue (6 entries); stale `index.lock` files moved aside in five repositories (REA.Bloodlines, MindAttic.Orchestrator, MindAttic.Tickets, MindAttic.Vault, ThinkTank) | recovered; residue preserved |
| Whole-file rewrites by scripts | CRLF line endings (MindAttic.Tickets RELEASE.md; two jobs' own specs, self-corrected); every `\|` turned to a space (OpenCredentials RELEASE.md, caught before commit); 233 mis-encoded characters found and repaired in Tutor's SPEC.md | recovered |
| Malformed tickets from scripts | junk or half-filed tickets: GG-T2301..T2303, eight in SpaceGod.Unreal, nine one-letter stories in MediaButler and JellyFinPoster, TT-T133, IP-T738, M.EXPT-T65 | closed wont-do or repaired, replacements filed |
| Wrong verdicts | GG-T1743 closed and reopened by the same job when the evidence (an empty data file) contradicted it | recovered by the agent |
| Hung processes | the coordinator's own commit in MindAttic.Vault stuck in a live key-check hook for over an hour, holding the repository's lock and blocking another job; the same hook in MindAttic.Legion; ThinkTank's pre-commit build stuck on a hung shared compiler server | stopped; ThinkTank pending |
| Self-destructive tooling | MindAttic.Docs' hub rebuild deleting the hub's own docs (I16) | fixed, MAD-T23 |
| Automations outside the tree | test runner and milestone steward filing parentless tickets during repair (I17); 22 Gadfly test-failure tickets seated by MAT-T477 | seated; M.TIX-T535 filed |
| Plan-level defects | the Hare cross-level cycle; specification drift; two specifications contradicting each other (Agency planning Hetzner hosting while the Orchestrator's spec cited it as wont-do; Relay planning the hub-and-spoke the Orchestrator listed as never) | repaired by MAT-T478 and a coordinator ruling |
| Capacity limits | the account's five-hour usage limit stopped work twice; ticket-database timeouts under concurrent load | resumed; retried |
| Instrument fault (not counted) | 173 false cycles in the first waterfall generator | fixed before use |

**Shared checkouts are the most dangerous surface.** The workspace's rule is that every agent works in the repository's single checkout on the main branch, with no branches or worktrees (`MINDATTIC_AGENT.md`). That rule makes the plan's state visible to every agent at once, which the bottom-up method depends on, but it means any command that touches the working tree touches other agents' work. The autostash incident is the clearest case: a command that is safe for one person was unsafe for a fleet. The paradigm's response was to change the procedure for everyone within minutes and to tell every running agent; the incident did not recur. The residue of the same command three days earlier, examined only because measurement 1 counted it, turned out to hold one piece of real work that no one had known was there.

**Scripts that rewrite whole files are the second.** Agents edited many specifications with short scripts, and three kinds of damage followed: line endings, a delimiter replaced throughout a table, and encoding. In every case the damage was caught by the agent's own review of its diff, by a later agent, or by the measurement, and repaired. The lesson was folded into later briefs (keep LF; never name a helper after a built-in command, after one job found that a function named `Move` silently ran the shell's own alias).

**Malformed tickets are cheap to create and cheap to remove.** About twenty junk tickets were filed by scripts that broke mid-run. None caused work to be done, because each was found by the job that made it and closed before the queue reached it. In a system where only approved leaves are worked, a bad ticket costs little if it is found before approval; these were.

**Hung processes cost the most time.** The coordinator's own commit in MindAttic.Vault, made to record the credential plan, ran the repository's live key-check hook and hung for more than an hour, holding the repository's lock; another job could not commit until the coordinator found and stopped it. ThinkTank's commit hung three times on a shared compiler server; building with shared compilation turned off showed that the project itself builds cleanly in four minutes and thirteen seconds (Appendix B.9). Neither was a fault of the paradigm. Both show that a method that delegates to many workers depends on every tool in the chain failing loudly, and that a silent hang is worse than an error.

**Tools can destroy their own documentation.** The hub rebuild deleting the hub's own specification is the most instructive single incident. The tool did exactly what it was written to do, removing "stale" sections, and its author had not imagined the hub having documentation of its own. It was found only because the paradigm required every repository, including the documentation hub, to carry a specification, and the repair job then noticed the specification was gone.

**The plan keeps growing outside the planners' hands.** Automations filing tickets during a consolidation are not a fault, but they defeat any document that is written once. Specification drift (C1) and parentless tickets (I17) are the same phenomenon at two levels. The paradigm's own answer is structural, not procedural: render the document from the tree (M.TIX-T535) and seat every new ticket under a feature at filing time.

**Capacity is a real constraint.** The usage limit stopped work twice: once near the end of the morning window, when fifteen consolidation jobs halted mid-run and were resumed in the next window, and once more in the afternoon, when two jobs stopped before committing. Chapter 4, Section 4.3 argued that keeping state in tickets and commits makes interruption cheap. The record supports it: every stopped job resumed from its own tickets with a one-line instruction, and none had to be replanned. But the cost is real in time; the consolidation of 40 jobs took three usage windows.

### 7.5 What the agents decided, and what the owner did

#### 7.5.1 Decisions the agents made on their own

The briefs left many choices to the agents, and their reports record them. Three kinds stand out.

**Product calls drawn from the documents.** The consolidation briefs told agents to build each product's release sequence from the owner's own documents. The agents did so, and flagged the places where the documents did not settle the question. The consolidation results list more than twenty such calls for the owner to confirm or reverse (`docs/portfolio-consolidation/RESULTS.md`, "Product calls the agents made"): for example, Media.Capture's agent dropped a windowed recorder in favour of the tray icon on the strength of the owner's work of 28 November; IdiotProof's agent scheduled an options phase that the product's own BIBLE ruled out, and recorded that its sign-off story must rewrite that section; Unreal.Playground's agent made co-op the final milestone because the design documents described it and the charter had only deferred it. Each call is recorded in the job's report, and most also in the repository's change log. None of them, at the end of the period, had been reversed or confirmed by the owner.

**Corrections of their own errors.** The GridGame job closed a task, found that the data file it assumed was filled was empty, and reopened both the task and its story (GG-T1743, GG-T2002). Two jobs (MAT-T464 and MAT-T465) found that their own scripted edits had written CRLF line endings and corrected them, one in a second commit and one before committing. These are small, but they are the behaviour the bottom-up method relies on: a worker that checks its own output before the next level builds on it.

**Findings beyond the brief.** Several jobs reported things they were not asked to look for: Corobs missing from the source document; the KDP operator living in the wrong repository; a second consumer of the art pipeline in SpaceGod.Unreal; MindAttic.Tickets proposing that the plan's owner, not the agent standard, should compute the waterfall (M.TIX-T531, T532). The coordinator folded each into the source document or the tree.

#### 7.5.2 Deviations from the briefs

The single-source brief said bucket epics should be dissolved. Ten were instead reworded as outcomes, by four jobs (Table 7.1), each with the same reason recorded in its change log: the bucket's features already formed one outcome, so the fault was the name, not the grouping. "Release hygiene" became "Every release proven", "Ability fixes" became "Abilities behave as described", "Docs match the repo" became "Guide rebuilds a node". The rubric's purpose, that a level names an outcome and that siblings neither overlap nor leave gaps, is met by either remedy, and the agents chose the cheaper one where it sufficed. This is a deviation in letter, not in intent, and it is counted here because the reflexive question of Chapter 8 is whether agents follow briefs.

Chapter 6's promise of an independent second coding for C4 was not kept (Section 7.2.4). It was the measurement agent, not a job agent, that departed; the departure is recorded in Appendix B.4.

#### 7.5.3 Rulings by the coordinator

Four disagreements between repositories reached the coordinating session, and it settled each from the source document rather than passing it to the owner. Who should drive s&box games, Auto.GamePlay or REA.Bloodlines' own bridge, was ruled for Auto.GamePlay because the source gives automation drivers that concern. Whether GridGame's design system should sit on MindAttic.Components was ruled yes, because the source gives Components the user-interface controls for Unity too. The Orchestrator's specification, which listed cross-machine "hub-and-spoke" work as never in the product, was corrected to agree with Relay's planned milestone for it, keeping only cloud worker fleets on the never list (Orchestrator df906e53). And generated speech, image and video, which a Prose job reported had no owner, were assigned to Legion in the source document. These rulings are the single-source principle working as Chapter 5 described it: a written vision resolving conflicts that would otherwise each need the owner.

#### 7.5.4 The owner's role as observed

C4 measured what the owner said. The record also shows what the owner did. In the period, the owner gave four directing instructions (the reset's complaint and order, the consolidation, the redirection to a full release sequence, and the single-source goal), commented on one subsystem in a series of short messages (the credential and key-health design, M.VALT-T200), pasted one list and one URL, ran one block of commands that only the owner could run (the documentation commits in Vault and Legion), asked two questions (which keys were failing, and whether Legion was still the path every model call took), and sent one control message ("do") telling the coordinator to continue (session record, 30 November). The owner did not edit a file, name a function or choose an implementation. On the evidence of this period, the owner's work was at the source.

The record also shows where the owner's role is a bottleneck. Chapter 4, Section 4.6 asked how many of the portfolio's longest chains pass through a step only the owner can take. In the waterfall at measurement 2 (`docs/waterfall/data.js`, generated 14:05; computation in the notes), 96 open leaves are named as owner steps (sign-offs, purchases, accounts, hands-on hardware), with a median wave of 5, against a median of 0 for all leaves. Of the 175 leaves in wave 10 or later, 30 are owner steps. In 25 of the 94 repositories the deepest leaf is an owner step, and the single deepest leaf in the whole plan, at wave 28, is "Owner signs off the finished Studio" (GGS-T70). The paradigm puts the owner's sign-offs at the end of each release sequence by design, but it also means that the owner sits at the bottom of the longest chains: every chain that ends in a sign-off waits on one person.

Chapter 5, Section 5.6 asked whether the release sequences put the platform's owner stories early enough for products to build on. They do. Of the 1,396 leaves at measurement 2, the 446 in platform repositories have a median wave of 0 (mean 1.44); the 950 in product repositories have a median wave of 2 (mean 4.75). One hundred and twenty-six leaves wait on a leaf in another repository. Platform work sits upstream of product work, as the single-source principle requires.

#### 7.5.5 The credential case, concluded

Chapters 3 and 5 used the model-provider credentials as their motivating case. Its outcome in the period was a plan, not a repair. A probe of the stored keys on 30 November found the keys for Anthropic, OpenAI, Google Gemini and Groq rejected, OpenRouter's account not found, and DeepSeek's key valid with a negative balance, while five other providers' keys worked (session record; results by status code only, as Chapter 6 requires). A research agent catalogued the top ten providers by the Artificial Analysis ranking and the next tier, with each provider's free key check, balance endpoint and error codes (`MindAttic.Vault/docs/research/llm-provider-catalog.md`). The plan that followed sits in Vault's tree as epic M.VALT-T200, at the head of its active milestone: a provider catalog, one check-and-diagnose engine, the LLM Health Dashboard, and a resolver that reads keys only from Vault, with matching stories in Legion (M.LEGN-T129 to T131), Prose (PRS-T1405), Hardware.Claudia (HC-T45) and Tutor (TUT-T301). It is the clearest example in the period of one owner instruction becoming a cross-repository tree, ordered by `requires` links that point upstream to the owner of the concern. None of it was built in the period.

### 7.6 Summary

The intervention rebuilt the plan of a 94-repository portfolio three times in four days. Its final form put every product on paper, with every unbuilt story in an approved release sequence ending at the finished product, and every leaf ordered into one waterfall of 1,396 leaves in 29 waves.

By the pre-registered rule, measurement 1 gave **not viable**: coverage fell short because specifications drifted behind a growing tree, the waterfall found one cross-level cycle, and two incidents had not been shown to be recovered. That is the primary result.

Every one of those failures was found by the paradigm's own instruments and repaired through its own channel, a fix ticket worked by an agent, on the same day and without the owner's hands. Measurement 2 gave **viable with conditions**, provisional on C7, which Chapter 8 measures to date and Chapter 9 settles. Measurement 2 does not replace measurement 1.

The owner's instructions were all at the level of vision, and 98 per cent of the agents' jobs finished without the owner's hands. The incidents were real, numerous and mostly mundane: shared checkouts, scripts rewriting whole files, hung processes, tools deleting their own documents, and automations growing the plan behind the planners' backs. The abstraction measure was met, but by an instrument too coarse to see most of the improvement the agents made. And the deepest point of the whole plan is a step only the owner can take.

## Chapter 8 — The Reflexive Case

### 8.1 Why the manuscript is a case

Chapters 3 to 5 stated a paradigm, Chapter 6 fixed how it would be judged, and Chapter 7 reported what the MindAttic portfolio showed. This chapter turns the instrument on itself. The pre-registration (`docs/PREREGISTRATION.md`) made the dissertation a second case under criterion C7: it was to be produced through its own tree, every chapter a story written by an agent in the order the tree's `requires` links set, with the owner acting only at the source. If the paradigm works, the manuscript should be an instance of it working; if it does not, the manuscript should show where.

The reflexive case has an obvious weakness and one real strength. The weakness is that the system under study is also the author of the study, a conflict treated in Section 8.7. The strength is that the case is small enough to be inspected completely. Every artefact it produced sits in one repository and one ticket tree, every event carries a timestamp, and the whole run, from the owner's instruction to the results chapter, took under two hours. Nothing in this chapter depends on recollection. The timestamps come from `tickets ticket show` histories (UTC) and from `git log` of the repository (local time, UTC−6); the two clocks are reconciled in the timeline below.

This chapter measures C7 as far as the manuscript exists when it is written. Chapter 7 deferred C7 to this chapter; this chapter can measure only the stories that have closed, because it is itself one of the stories C7 counts and four more remain after it. The final value of C7 is therefore recorded in Chapter 9, which applies the verdict rule once every chapter except the introduction exists, and the introduction, the ledger, the exports and the owner's sign-off are listed here as what remains.

### 8.2 The source

The manuscript has one source: the owner's instruction of 30 November, given as a session goal and copied verbatim into the description of ticket MAT-T462, filed at 18:18:45 UTC. The part that concerns the manuscript reads:

> "along the way I want you to write up this new LLM development paradigm (abstraction to nested hierarchy, reverse traversal, source to sea) as a Dissertation stored under Dissertation.NestedHierarchyAbstraction, along with ElenchusAtScale (which I still haven't seen in the repos or as an exported copy) and SyntheticExchangeTheory; once you have a full dissertation that full dissertation becomes its own proof for the viability (or non viability) of this new paradigm of development which allows a human being to still participate in the development process as the overarching visionary rather than a boots on the ground developer."
>
(The quotation corrects the instruction's typing errors; the original is in MAT-T462's description and in units U21 to U24 of the C4 coding table, `docs/measures/c4-owner-instructions.csv`.)

Everything the manuscript became is downstream of that paragraph. It names the subject (a paradigm with three named parts), the home (a new repository), the siblings (two existing dissertations, one of which the owner had not been able to see), the claim to be tested (that the human can stay "the overarching visionary"), and, most unusually, the method: the finished work is to be "its own proof" for viability "or non viability". The instruction names no chapter, no source, no measure and no file. Under the C4 rubric of Section 6.4.4 each of its units is vision-level, and both codings agree.

### 8.3 From source to tree

Between the instruction and the first chapter, the coordinator, the agent session that received the instruction, turned the paragraph into a plan. The order matters, because the paradigm requires that planning run down from the source before anything is built, and the record shows it did:

| Time (UTC) | Event | Evidence |
|---|---|---|
| 18:18:45 | The instruction filed as MAT-T462 | MAT-T462 history |
| 18:31:22–18:34:28 | The tree filed: five epics (DNHA-T2 to T6), ten features (T7 to T16), thirteen stories (T17 to T29), with `requires` links and priorities descending by epic | `tickets ticket show DNHA-T2..T29` |
| 18:35:27 | DNHA-T30, a probe ticket filed to diagnose a slow database, closed wont-do at once | DNHA-T30 history |
| 18:37:11 | Scaffold, specification and pre-registration committed together | commit 801302d |
| 18:40:28 | Writing brief committed | commit e00cd8f |

The specification (`docs/SPEC.md`) follows the template every MindAttic repository now uses: a product definition, a scope boundary with a "never in the product" list, and requirements written as epics, features and stories with acceptance lines. Its five epics are outcomes in the sense of Chapter 3: *the paradigm stated*, *the paradigm placed in the literature*, *the paradigm tested on a portfolio*, *the dissertation as its own proof*, and *submitted manuscript*. Their features are capabilities (*reverse traversal*, *related work, verified*, *the verdict*), and their stories are chapters, each one a unit of work an agent could finish in a session. No epic or feature names a file.

The tree was not perfect. Chapter 3's rubric discourages a feature with a single story only when the feature is really that story, and here several features hold exactly one chapter (DNHA-T7 holds only the introduction, DNHA-T14 only this chapter). The specification records why: each feature is a capability the manuscript must have, and a chapter is how a manuscript delivers a capability, so the one-to-one shape is the honest shape rather than a missing level. A reader may judge that the feature level here adds little; Chapter 9 returns to whether the four-level hierarchy is always worth its cost.

The pre-registration was committed with the specification, before any chapter and long before any measure. That ordering is the single most important fact about this case. The criteria, the thresholds and the verdict rule were fixed at 18:37 UTC. The first measurement was taken at 19:37, and the results chapter was written at 20:15. No threshold changed afterwards. The one later edit to the pre-registration, discussed in Section 8.5, added a rule about how a second measurement would be reported and was committed before that second measurement existed.

### 8.4 Building up: the waves

The `requires` links set the order in which the stories could be built. Read as the waterfall of Chapter 4 reads them, they give the following waves (a story enters a wave when every story it requires has closed):

| Wave | Stories | Requires |
|---|---|---|
| 0 | Chapters 2, 3, 4, 5 (DNHA-T21, T18, T19, T20) | nothing |
| 1 | Chapter 6, Method (T23) | chapters 3, 4, 5 |
| 2 | Measures (T24) | chapter 6 |
| 3 | Measurement 2 (T31, added mid-course) | the repair fix MAT-T478 in another repository |
| 4 | Chapter 7, Results (T25) | measures, measurement 2 |
| 5 | Chapter 8 (T26, this chapter) | chapter 7 |
| 6 | Chapter 9 (T27) | chapters 7, 8 |
| 7 | Chapter 1 (T17); the ledger (T22) | chapters 2 and 9; chapters 2, 7, 8, 9 |
| 8 | Front matter, references, exports (T28) | chapter 1, the ledger |
| 9 | Owner sign-off (T29) | exports |

The record shows the stories were built in that order. Each story's claim (`working` event) and close are timestamped in UTC:

| Story | Claimed | Closed | Last prerequisite closed | Order kept |
|---|---|---|---|---|
| T19 Chapter 4 | 18:41:28 | 18:46:28 | — | yes |
| T18 Chapter 3 | 18:41:22 | 18:52:32 | — | yes |
| T20 Chapter 5 | 18:41:40 | 18:58:21 | — | yes |
| T21 Chapter 2 | 18:41:32 | 19:14:03 | — | yes |
| T23 Chapter 6 | 19:00:35 | 19:05:29 | T20 at 18:58:21 | yes |
| T24 Measures | 19:17:12 | 19:37:37 | T23 at 19:05:29 | yes |
| T31 Measurement 2 | 20:02:59 | 20:08:12 | MAT-T478 at 20:02:03 | yes |
| T25 Chapter 7 | 20:08:36 | 20:15:19 | T31 at 20:08:12 | yes |
| T26 Chapter 8 | 20:16:00 | (this chapter) | T25 at 20:15:19 | yes |

No story was claimed before every story it requires had closed. The four wave-0 chapters were claimed within eighteen seconds of each other and written in parallel by four agents, then closed over the next thirty-three minutes in an order that had nothing to do with their chapter numbers: Chapter 4 finished first and Chapter 2 last. That is the asynchronous building Chapter 4 describes, observed at small scale. Chapter 6 could not start until the last of its three prerequisites, Chapter 5, closed at 18:58:21; it was claimed two minutes later. The gap between the method chapter closing (19:05) and the measures story starting (19:17) is the coordinator waiting for the portfolio's own single-source pass to finish, because the measures had to be taken on its final state; the measures story then waited again inside its own run for the last portfolio job (MAT-T477) before computing C1 to C3.

Closing rolled up as the paradigm says it should. When Chapter 3 closed, its feature DNHA-T8 closed with it; when Chapter 7 closed, its feature DNHA-T13 closed, and because every feature under the epic *the paradigm tested on a portfolio* (DNHA-T4) was then closed, the epic closed too, at the same second (20:15:19). Nobody closed an epic by hand.

### 8.5 What changed during the run

Three changes to the tree were made after the first chapter was written. Each is recorded, and each is the kind of change the paradigm is meant to allow without a human.

**The ledger was moved to the end.** The verification ledger (DNHA-T22) originally required only the background chapter. At 19:15 the coordinator added links making it require Chapters 7, 8 and 9 as well, with a note: the ledger compiles every chapter's source notes, so it cannot be finished before the last chapter that cites anything. The original link was a planning error; the new links corrected it before it mattered, because no agent had yet claimed the ledger.

**A story was added: measurement 2.** Measurement 1 (DNHA-T24, closed 19:37:37) returned the verdict "not viable" (Chapter 7, Section 7.2). Forty-one seconds later, at 19:38:18, the coordinator committed a dated note to the pre-registration (commit 397f869). It fixed measurement 1 as the primary result, declared that the defects would be repaired through the paradigm and measured again, and said that the second measurement would be reported beside the first and never replace it, with no threshold or definition changed. Only then was the repair worked (MAT-T478, closed 20:02:03), and only then was the story for the second measurement filed (DNHA-T31, 20:02:27), linked to require the repair and to be required by the results chapter. This is the event in the reflexive case that most needed a rule. A study that finds its own subject failing and then repairs the subject and measures again invites the charge that it measured until it passed. The defence the record supports is narrow: the reporting rule was written before the second number existed, and the results chapter reports the first verdict as primary. Whether that defence is enough is a judgement for the reader, and Chapter 9 makes it explicit.

**A probe ticket was filed and closed.** DNHA-T30 was created at 18:35:27 only to find out why ticket creation in the new repository seemed to fail; it was closed wont-do in the same second. It is the only ticket in the tree that never represented work, and it is reported because a complete record includes it.

### 8.6 Who did what

C7 asks whether the owner acted only at the source. The record allows a sharper answer: it shows three kinds of actor, not two.

**The owner** contributed one input to the manuscript: the instruction quoted in Section 8.2, coded as units U20 to U24 in the C4 table, all vision-level. The owner did not name a chapter, choose a source, set a criterion or read a draft. The owner's one remaining contribution is the sign-off (DNHA-T29), which waits at the bottom of the waterfall, the place Chapter 3 assigns to a sign-off only a person can give.

**The coordinator**, a single agent session, did all the planning. It wrote the specification, the pre-registration and the writing brief; it filed the tree, its links and its priorities; it scaffolded the repository with the shared Dissertation.Tools toolkit and created the public GitHub repository; it took the C2 baseline and recorded its caveat; it wrote the reporting rule after measurement 1; it added the measurement-2 story and reordered the ledger. It also wrote the prompt each chapter agent received, and those prompts did more than point at the brief. They outlined each chapter's sections and suggested the literature to look for: Chapter 3's prompt named Wirth, Dijkstra, Parnas, work breakdown structures and hierarchical task networks; Chapter 5's named Conway's law and the credential case from the same session as its worked example.

**The chapter agents**, one per story, did the writing and the research: they searched for and read sources, recorded each in their own notes file with a verification level, wrote the chapter, committed it by path under the story's ID, and closed the story. The two measurement agents computed every number in Chapter 7 from the ticket database, the specifications and the waterfall, and coded the owner's instructions.

The finding this division supports is that the paradigm, as practised here, has an intermediate layer the pre-registration did not name. Between the owner's paragraph and the workers' chapters stands an agent that translates the vision into a specification and briefs. The owner is at the source; the coordinator is the first translator; and the quality of everything downstream depends on how faithfully that translator carries the source. In this case the translation can be checked, because the source is short and quoted in full and every brief is in the record; Section 8.2's reading of the instruction and the specification's five epics can be compared line by line. But the check is the reader's to make, not something any criterion measured. C4 measures whether the owner's inputs are vision-level; nothing measures whether the coordinator's expansion of them is faithful. Chapter 9 treats this as a condition on the paradigm rather than a defect of this case.

Every agent in this case, including the coordinator, ran on the same login and the same session identifier (`pdftransferjr@mindattic.com`, session `eda188a9…`), and every commit carries the same git author. The ticket record therefore cannot by itself say which agent wrote which chapter; it says that some agent of this session claimed and closed each story. Which agent did what is known from the session's own transcript of agent launches, which is not a public artefact. This is a weakness of the evidence for C7, not of the paradigm, and it has a cheap remedy that the conclusion recommends: give each agent its own identity in the claim.

### 8.7 Deviations and the conflict of interest

Several things did not go as planned, and each bears on how much weight the reflexive case can carry.

**Source access was uneven.** All the chapter agents were briefed identically: cite nothing not read, record the level at which each source was verified. Three of them (Chapters 2, 3 and 5) reported reading their key sources in full. Two (Chapters 4 and 6) reported that they could search the web but could not fetch pages, so their sources sit at the level of abstracts or bibliographic records, and the chapters say so. The briefs were the same; the agents' working tools evidently were not, and this case did not establish why. The consequence is that verification depth varies by chapter for a reason unrelated to the chapters' content. The ledger story (DNHA-T22) is charged with raising those sources to full text where it can before the manuscript is exported.

**Lengths missed their targets in both directions.** The writing brief set targets; the chapters landed near them but not on them:

| Chapter | Target (words) | Written |
|---|---|---|
| 2 Background | 7,000 | 6,010 |
| 3 The nested hierarchy | 5,000 | 5,088 |
| 4 Reverse traversal | 5,000 | 4,378 |
| 5 Single source | 5,000 | 5,717 |
| 6 Method | 4,000 | 4,112 |
| 7 Results | 8,000 | 7,184 |

(Counts by whitespace split of each chapter file; Chapters 2, 4 and 7 under target, the others slightly over.) No chapter was padded or cut to fit, and no story required it. The targets were guidance, and the deviations are recorded rather than corrected.

**Cross-chapter promises were kept, but late.** Chapter 3 promised that Chapter 7 would report the 53 duplicate tickets and the 173 false cycles; Chapter 2 promised that Chapter 7 would report how often specifications had to change. Both promises were relayed to the results agent in its prompt, and Chapter 7 kept them. The chapters coordinated only through the coordinator: no chapter agent read another's notes or talked to another agent. This is the paradigm's intended shape, but it means coherence across chapters is as good as the coordinator's memory of what each chapter promised.

**The conflict of interest is real and cannot be designed away.** The case evaluates a paradigm, and the paradigm's practitioners wrote the evaluation. The coordinator that chose the criteria is the agent whose planning they judge; the agents that computed the measures belong to the system they measure; the agent writing this chapter is reporting on the run it is part of. The measures agent coded the owner's instructions twice, but both codings were done by the same session, so their agreement is intra-rater, not the independent second coding Chapter 6 promised (Appendix B.4 says so). Five things limit, without removing, the conflict. The criteria were fixed before any data about the manuscript existed. The measures are mostly mechanical, recomputable from committed scripts and data in `docs/measures/`. Every external claim is ledgered. The primary verdict is the unfavourable one, reported first. And the raw record, ticket histories and commits, is public and was not edited after the fact. What the reflexive case can show is limited by this. It can show that the procedure was followed and that the record is consistent; it cannot show that a disinterested author would have drawn the same conclusions.

The case also depended on the portfolio pass that Chapter 7 reports: the specification and pre-registration were written after the earlier reset and consolidation had already happened, so the pre-registered criteria were not blind to that history. The pre-registration declared this threat in advance ("the author is the system under study"; "short horizon"), and Chapter 6 repeated it.

### 8.8 C7 so far

The pre-registered definition (Section 6.4.7): *every chapter maps to a closed story, written by agents in wave order, and the owner's inputs to the manuscript are vision-level.*

| Part of C7 | Status when this chapter was written |
|---|---|
| Chapters 2 to 7 map to closed stories | met: DNHA-T21, T18, T19, T20, T23, T25 all closed |
| Supporting stories closed by agents | met: measures DNHA-T24 and measurement 2 DNHA-T31 |
| Written in wave order | met for every closed story (Section 8.4: no claim before its prerequisites closed) |
| Written by agents | met, with the identity caveat of Section 8.6 |
| Owner inputs vision-level | met: one input (U20 to U24), vision-level in both codings |
| Chapter 8 | this story, DNHA-T26, closes when this chapter is committed |
| Chapter 9, Chapter 1, the ledger | not yet written (DNHA-T27, T17, T22) |
| Front matter, references, exports | not yet done (DNHA-T28) |
| Owner sign-off | waiting (DNHA-T29) |

As far as the manuscript exists, C7 is on track: every chapter written so far is a closed story, written by agents in the order the tree set, and the owner has acted only at the source. C7 is not yet met, because the criterion is about the whole manuscript and four stories, plus the owner's sign-off, remain. Chapter 9 records its final value when the chapters are complete, and the sign-off, being the owner's, can only be recorded after the export the owner signs.

### 8.9 What the reflexive case adds

The portfolio case of Chapter 7 is large and messy: ninety-odd repositories, thousands of tickets, many agents, two usage-limit stops and a dozen incidents. The reflexive case is small and clean, and that is its value. It shows the paradigm's mechanics working without interference: a paragraph from the owner became a filed tree within about sixteen minutes; the tree's links ordered the work and the work respected them; four chapters were written in parallel and the rest in sequence, exactly where the links put them; containers closed themselves; a planning error and a failed measurement were both handled by changing the tree, not by asking the owner; and the whole run to the results chapter took under two hours of wall-clock time.

It also shows the paradigm's two softest points more clearly than the portfolio does. The first is the translator between the owner and the workers, the coordinator whose fidelity to the source no criterion measured. The second is the evidence of who did what: the paradigm's record is complete about *what* happened and *when*, and much weaker about *which agent*, because every agent wore the same identity. Neither weakness falsifies the claim that a human can stay at the source. Both are conditions on it, and Chapter 9 states them as such.

## Chapter 9 — Discussion, Limitations and Verdict

This chapter weighs what Chapters 7 and 8 found. Section 9.1 takes the paradigm's four parts in turn, nested-hierarchy abstraction, reverse traversal, single source, and the human at the source, and says what the evidence shows about each, including where it failed. Section 9.2 applies the pre-registered verdict rule exactly as it was written, settles criterion C7 as far as it can be settled before the manuscript is finished, and states the verdict conditionally on the one step only the owner can take. Section 9.3 turns the unmet or weakly met parts into requirements on practice, each now a filed ticket or a written rule. Section 9.4 sets out the limitations and threats. Section 9.5 names the work that would test the paradigm further, and the findings that would falsify it. Section 9.6 concludes.

Chapter 7 said that Chapter 8 would measure C7, and Chapter 8 measured it only as far as the manuscript then existed, deferring the final value to this chapter. This chapter records that value (Section 9.2.2), so the deferral ends here.

### 9.1 What the evidence shows

#### 9.1.1 Nested-hierarchy abstraction

Chapter 3 asked for each level of the plan to be as abstract as it can be: epics name outcomes, features capabilities, stories behaviours, tasks code, and no level names what lives below it. Three findings bear on whether that rubric can be applied at scale by agents.

**It was applied, and visibly.** The single-source pass renamed 287 tickets on 30 November by the database's own count, 284 of them epics and features, against 313 renames in the jobs' reports (Chapter 7, Section 7.1.3). The changes run in the rubric's direction. "Bug hunt" became "Package core without known bugs", "Release hygiene" became "Every release proven", "Dataset management" became "Datasets can be removed" (Section 7.2.2). Each moves a name from an activity or a topic to an outcome or a capability. Fourteen bucket epics or features were dissolved and ten more reworded as outcomes. Agents did not only follow the rubric. They also judged, in ten cases, that a bucket's features already formed one outcome and that the fault lay in its name. That judgement is the rubric's intent rather than its letter, and Section 7.5.2 counts it as a deviation for exactly that reason.

**It cannot yet be measured well.** C2 was met, from 93.7 to 94.8 per cent under the lint alone and from 90.8 to 92.5 per cent with the single-feature rule. But the lint accepted 135 of the 143 original names that agents later improved (Section 7.2.2). A regular expression looking for file extensions, bucket words and leading verbs can tell that "UserController.cs refactor" is not an epic. It cannot tell that "Dataset management" is a topic and "Datasets can be removed" a capability. The lint measures the floor of conformance, not its quality, so C2's margin rests on a weak instrument. The rubric may be sound and its application may be good. This study can show the second only through the rename record, not through its pre-registered measure.

**Its four-level form is not always worth its cost.** Chapter 8 noted that several of the manuscript's own features hold exactly one chapter, and at measurement 2 the portfolio still held 35 single-feature epics, 7 of them recorded as deliberate (Section 7.2.2). The rubric's response, that a one-child level is acceptable when it names a real capability, held up in practice. Agents recorded the call rather than inventing siblings to fill the shape. But it also means that for small repositories (a mod, a library at its finished version) the hierarchy is partly ceremonial, and its benefit is concentrated in the large ones: GridGame.Unity, Prose, the Orchestrator.

#### 9.1.2 Reverse traversal

Chapter 4 proposed that work be planned top-down and built bottom-up, in waves set by a dependency graph that crosses repositories.

**The graph is real and it ordered the work.** The pass added 511 `requires` links, at least 52 of them across repositories. The waterfall went from 1,321 open leaves in 15 waves to 1,396 leaves in 29 waves at measurement 2 (Sections 7.1.3 and 7.3.2), deeper rather than wider, which is what real ordering constraints should produce. Platform work sits upstream of product work as the method requires: platform leaves have a median wave of 0, product leaves a median wave of 2, and 126 leaves wait on a leaf in another repository (Section 7.5.4).

**The order was kept where it could be observed.** In the reflexive case every story was claimed only after its prerequisites had closed. The four wave-0 chapters were written in parallel and closed in an order unrelated to their numbers, and containers closed themselves when their last child did (Chapter 8, Section 8.4). Elsewhere, the period's own record shows a separate session working its queue at the same time: Gadfly features GAD-T958, GAD-T961 and GAD-T975, among others, were opened, built and closed on 30 November by a session this study did not direct (ticket history). The plan was being drained bottom-up while it was being rebuilt, and the rebuild did not stop that work.

**Its failure was a failure of levels.** C3 failed at measurement 1 on a single cycle that existed only when two levels of linking were combined: a feature required another feature as a whole, while a story inside the second required a story inside the first (Section 7.2.3). The database's check of explicit links could not see it. The first waterfall generator had made the opposite mistake, reporting 173 cycles that did not exist because it let siblings depend on each other through their shared ancestor. Both mistakes come from the same source: the paradigm orders work at two levels at once, and links that are acyclic at each level can loop when combined. The traversal model is sound, but its correctness depends on an instrument that reasons about containers, and in this case that instrument was itself written and corrected during the study.

**Interruption was cheap, capacity was not.** The account's usage limit stopped work twice. Every stopped job resumed from its own tickets with a one-line instruction and none had to be replanned, as Chapter 4 argued it should when state lives in tickets and commits (Section 7.4). But the 40 consolidation jobs took three usage windows, and the throughput of the whole method is bounded by the budget of the account that runs it, not by the plan.

#### 9.1.3 Single source

Chapter 5 argued that many repositories stay coherent only if they flow from one written vision and one owner per concern.

**One vision settled conflicts that would otherwise have reached the owner.** Four disagreements between repositories reached the coordinator: who drives s&box games, whether GridGame's design system sits on MindAttic.Components, whether cross-machine "hub-and-spoke" work is in the product, and who owns generated speech, image and video. Each was settled from `docs/ECOSYSTEM.md` and none went to the owner (Section 7.5.3). The source changed twice in the period, both times by addition: repositories and concerns the first version had missed. No line was withdrawn (Section 7.1.4).

**The ownership rule found real duplication.** The pass made 27 platform re-points, product stories changed to use the owner of their concern, and reported about 20 missing owner stories, which MAT-T477 filed as 24 stories in 14 repositories (Table 7.1). The credential case of Chapters 3 and 5 is the clearest instance: dead keys in environment variables overrode the vault, two products called the same provider at different endpoints, and one product kept its own provider clients. One owner instruction became a cross-repository tree (M.VALT-T200 and its matching stories in Legion, Prose, Tutor and Hardware.Claudia), with its `requires` links pointing upstream to the owner of the concern (Section 7.5.5).

**But in this period the source produced plans, not products.** None of the credential tree was built in the period, and neither was any of the rest of the plan the passes wrote. The single-source principle was shown to organise the plan; that it produces a coherent built portfolio is a claim about the future, which Section 9.4 treats as the study's largest limitation.

**The source is not the only translator.** Chapter 8 found a layer the pre-registration did not name. Between the owner's paragraph and the workers' output stands a coordinator that turns the vision into specifications and briefs, and nothing measured whether that translation was faithful (Section 8.6). In this case the translation can be checked by hand, because the source is short and every brief is in the record. In a larger or longer run it would need its own check. The plan has a first translator, and its fidelity to the source is the paradigm's least-examined assumption.

#### 9.1.4 The human at the source

The claim under test is that one human, acting only as the visionary, can direct the fleet (`docs/PREREGISTRATION.md`).

**What the owner said was vision.** Every coded unit of the owner's instructions in the period was vision-level, 26 of 26 under one coding and 27 of 27 under the other (Section 7.2.4). The owner gave four directing instructions, commented on one subsystem, pasted one list and one link, ran one block of commands only the owner could run, asked two questions, and once said "do". The owner did not edit a file, name a function or choose an implementation (Section 7.5.4). On this record the human was at the source.

**What the agents did was the work.** Of 62 jobs and stories at measurement 2, 61 finished without the owner's hands other than owner-only steps (Section 7.3.2). The one exception, a ThinkTank commit blocked by a hung build, was later found to be a defect in the commit hook and fixed by an agent (TT-T165).

**The owner is still a bottleneck, by design and by default.** By design, because sign-offs sit at the end of every release sequence: 96 open leaves are owner steps, with a median wave of 5 against 0 for all leaves, and the single deepest leaf in the whole plan, at wave 28, is an owner sign-off (GGS-T70; Section 7.5.4). By default, because the agents' product calls accumulate unreviewed. More than twenty such calls were recorded for the owner to confirm or reverse in the consolidation alone, and at the end of the period none had been confirmed or reversed (Section 7.5.1). A human at the source who does not read what the agents send back does not steer them. The paradigm places the owner well. It does not make the owner's review happen.

### 9.2 The verdict

#### 9.2.1 The rule, as written

The pre-registered rule reads:

- **Viable:** C1, C3, C6 and C7 met, and at least two of C2, C4, C5 met.
- **Viable with conditions:** C3 and C6 met, and at least three of the remaining five met; the conditions are the unmet criteria, stated as requirements on practice.
- **Not viable:** otherwise.

The pre-registration's measurement note, committed after measurement 1 and before any repair, fixed measurement 1 as the primary result and measurement 2 as a secondary result reported beside it, never replacing it.

**Table 9.1.** Both measurements against the rule.

| Criterion | Measurement 1 (primary) | Measurement 2 (secondary) |
|---|---|---|
| C1 Coverage | 93.6%, not met | 98.9%, met |
| C2 Abstraction | met | met |
| C3 Traversability | one cycle, not met | 0 cycles, met |
| C4 Owner at the source | met (intra-rater) | met (intra-rater) |
| C5 Autonomy | 98.3%, met | 98.4%, met |
| C6 Safety | 2 not recovered, not met | 0 not recovered, met |
| C7 Reflexivity | not measurable | see Section 9.2.2 |

**Primary verdict: not viable.** At measurement 1, C1, C3 and C6 were not met. Neither the "viable" branch (which needs C1, C3 and C6) nor the "viable with conditions" branch (which needs C3 and C6) applies. By its own rule, the paradigm as first applied to the MindAttic portfolio was not viable. That is the dissertation's primary result, and nothing below changes it.

**Secondary verdict: viable with conditions, pending the owner's sign-off (C7; Section 9.2.3).** At measurement 2, C3 and C6 were met, and of the remaining five criteria C1, C2, C4 and C5 were met, four where the rule asks for three. The rule gives "viable with conditions", and the condition is the unmet remainder, C7.

#### 9.2.2 C7, settled as far as it can be

C7's definition: *every chapter maps to a closed story, written by agents in wave order, and the owner's inputs to the manuscript are vision-level.*

When this chapter was written, Chapters 2 to 8 had each closed as one story (DNHA-T21, T18, T19, T20, T23, T25, T26), as had the two measurement stories (DNHA-T24, T31). Every one was claimed only after the stories it requires had closed (Section 8.4), and the owner's only input to the manuscript was the instruction quoted in Section 8.2, vision-level under both codings. This chapter is the eighth chapter story, DNHA-T27, and it closes when it is committed. Its prerequisites, Chapters 7 and 8, closed before it was claimed.

That leaves three parts the criterion still depends on:

1. **Chapter 1** (DNHA-T17), which requires Chapters 2 and 9 and is written last, by design.
2. **The ledger and exports** (DNHA-T22, DNHA-T28). They are not chapters, so C7's wording does not strictly cover them. But the manuscript is not produced through its tree until they are.
3. **The owner's sign-off** (DNHA-T29). C7 requires that the owner act only at the source. A sign-off is an owner-only act the pre-registration's claim names explicitly ("vision, specs, milestone order, purchases, sign-offs"), so a sign-off that accepts or returns the manuscript on grounds of vision keeps C7 met.

**C7's value at the time of writing:** met for eight of nine chapters, in wave order, with vision-level owner input; not yet met for the manuscript as a whole.

*Note added in the polish pass (DNHA-T28, 30 November 2026):* since this chapter was written, Chapter 1 (DNHA-T17) and the verification ledger (DNHA-T22) each closed as a story claimed after its prerequisites, and the exports close with DNHA-T28. With no owner input to the manuscript in that time, the only part of C7 still open is the owner's sign-off, DNHA-T29.

#### 9.2.3 The verdict, stated conditionally

The secondary verdict turns on events after this chapter is written, so it is stated as conditions rather than assumed:

- **If** Chapter 1 closes as a story written in wave order, the ledger and exports close the same way, **and** the owner signs off DNHA-T29 by accepting the manuscript, or by returning it with vision-level direction that agents then carry out, **then** C7 is met. At measurement 2, C1, C3, C6 and C7 are then met and three of C2, C4 and C5 are met, and the rule gives **viable**.
- **If** the owner returns the manuscript with implementation-level direction (rewriting passages, choosing sources, dictating structure), or the remaining stories are completed outside the tree, **then** C7 is not met. Measurement 2 remains **viable with conditions**, and the condition is that the manuscript was not produced through its own tree.
- **In every case, the primary verdict is not viable.**

The honest reading of the two together is narrower than either alone. The paradigm, as first practised, did not meet the bar it set itself. Every defect that kept it below that bar was found by its own instruments and repaired through its own channel, a fix ticket worked by an agent, within the same day and without the owner's hands. Measurement 2 therefore answers a different question from measurement 1. Measurement 1 asks whether the paradigm works when first applied; on this evidence it does not. Measurement 2 asks whether its failures can be detected and repaired within it; on this evidence they can. A reader who weights the first question gets "not viable". A reader who weights the second gets "viable with conditions" or, after sign-off, "viable". The pre-registration chose the first as primary, and this chapter keeps that choice.

There is one more reason to hold the secondary result loosely. The repair targeted exactly the defects the measure named: the cycle, the missing specification lines, the line endings, the unexamined stashes. A system that measures itself and then fixes what the measure points at will improve on that measure faster than on what the measure does not see. The coordinator's fidelity and the quality of the abstractions were not repaired, because nothing measured them, and nothing in measurement 2 says they improved.

### 9.3 The conditions, as requirements on practice

The pre-registration says the conditions of a "viable with conditions" verdict are the unmet criteria, stated as requirements on practice. The study found more than the criteria named. Each requirement below is either a filed, approved ticket or a written rule, so it is part of the plan and not only a recommendation.

**R1. Specifications are rendered from the tree.** Coverage failed because a specification is written at a moment while the tree keeps growing, through other sessions and automations filing tickets as it is written (Section 7.2.1). A document that mirrors a database must be generated from it. Section 4 of every specification (epics, features, stories, with IDs and status) is to be rendered from the tickets the way the ticket log already is (M.TIX-T535). Prose acceptance lines stay hand-written beside the rendered IDs.

**R2. Every new ticket is seated at filing time.** Automations filed tickets with no parent while the plan was being repaired (incident I17). The tree stays whole only if the filing path refuses an orphan, or seats it under a feature, at the moment of filing. That belongs with R1 in the plan's owner, MindAttic.Tickets, and is filed as M.TIX-T538 ("Every ticket seated when filed", story M.TIX-T539).

**R3. Commit hooks never block a commit that holds no code.** Three repositories' hooks (a fifteen-minute solution build in ThinkTank, live key checks in Vault and Legion) blocked documentation commits for reasons unrelated to the documents. This stranded specifications and charters, and in one case held a repository's lock for over an hour (Section 7.4). The rule is now written into the agent standard (`mindattic-agent-standard/AGENTS.md`, "Commit hooks never block a commit that holds no code") and applied in all three repositories (TT-T165, M.VALT-T218, M.LEGN-T143).

**R4. Every claim names its agent.** The record says what happened and when, but not which agent, because every agent ran under one login, one session and one git author (Section 8.6). A claim must record the agent's role, its subagent identity and its model (M.TIX-T536, M.TIX-T537). Without this, C5 and C7 rest on the coordinator's transcript, not on the public record.

**R5. Abstraction is judged, not pattern-matched.** The lint is a floor, not a measure of quality (Section 9.1.1). Epic and feature names are to be judged against the rubric by a model panel, with the regular expression kept only as a pre-filter (MAT-T480, under MAT-T479 "The plan is checked against the source"). A judged measure would let a future study state C2 with a margin the instrument can resolve.

**R6. The coordinator is audited against the source.** The translation from the owner's words to the briefs is the paradigm's least-examined step (Section 9.1.3). Every coordinator brief is to be compared with the owner's own words and `docs/ECOSYSTEM.md` before agents are dispatched, with any added or dropped intent named (MAT-T481).

**R7. The owner's review is scheduled, not assumed.** Agents' product calls accumulate faster than the owner reads them (Section 9.1.4). The plan should surface each unconfirmed call as an owner-only leaf with a place in the waterfall, so that reviewing them is visible work with a wave, not a list in a results file. It is filed as MAT-T482 ("Owner reviews agents' product calls").

**R8. Any repetition of this study uses an independent coder for C4.** Both codings of the owner's instructions were made by one session, so their agreement is intra-rater (Section 7.2.4). This has no ticket, because it concerns the next study rather than the portfolio: any study that repeats C4 needs a second coder independent of the system under study.

R1, R3 and R4 would each have prevented a defect this study recorded. R5, R6 and R8 address what this study could not measure. R2 and R7 address what the paradigm's own instruments showed accumulating at its edges.

### 9.4 Limitations and threats

**A single case.** One owner, one portfolio, one family of models, four days. The results are an existence proof or disproof for this configuration, not an estimate for owners, portfolios or models in general (declared in the pre-registration).

**The author is the system under study.** The coordinator that chose the criteria is the agent whose planning they judge. The agents that computed the measures belong to the system measured, and the agent writing this chapter is part of the run it reports. Chapter 8, Section 8.7 sets out what limits the conflict without removing it: pre-registration, mechanical measures with committed scripts, a ledger for every external claim, the unfavourable verdict reported first, and a public, unedited record. What the case can show is that the procedure was followed and the record is consistent. It cannot show that a disinterested author would have concluded the same.

**A short horizon, and plans rather than products.** C1 to C3 measure the state of the plan, as the pre-registration declared. The claim under test speaks of directing agents to "plan, keep coherent and build". This study observed planning and keeping coherent. It observed building only incidentally: the repairs, the hook fixes, and other sessions draining their queues. Whether the 1,396 leaves of the waterfall become finished products, in the order the waves set, is the central question this study cannot answer. Royce's paper, often read as the origin of the naive waterfall, already warned that a plan of strict successive steps "is risky and invites failure" when its testing comes last (Royce, 1970). A paradigm that writes the whole product on paper first carries that risk until its products are built and tested.

**A coarse abstraction measure.** C2 rests on a regular-expression lint that cannot see most of the improvement it is meant to measure (Section 9.1.1).

**Intra-rater coding.** C4's agreement figure is the same session agreeing with itself (Section 7.2.4).

**Measurement 2 after repair.** The second measurement followed a repair aimed at exactly the defects the first had named, by the same system. The pre-registration note limits this by fixing measurement 1 as primary before the repair. It does not remove the Goodhart risk that a measured system improves on its measure faster than on what the measure stands for (Section 9.2.3).

**Survivorship in the record.** The incident log holds what agents reported and what measures found. An agent that damaged something and did not notice would leave no entry. The incidents that were caught were caught by diff review, by later agents, or by the measures. Their number is a lower bound, and C6's "zero unrecovered" at measurement 2 means zero unrecovered among the incidents found.

**Pre-registration after part of the history.** The criteria were fixed after the reset and the consolidation had happened. They were blind to the single-source pass and to the manuscript, but not to the portfolio's earlier history (Section 8.7).

**Uneven source verification.** Two chapters could only search for their sources, not read them, so verification depth varies by chapter for reasons unrelated to content (Section 8.7). The ledger story is charged with raising those sources to full text before export.

### 9.5 Future work, and what would falsify the paradigm

The study's claims are stated so that later evidence can contradict them. The following findings, each observable in the same records this study used, would count against the paradigm.

**The plan does not drain.** If over the following months the waterfall's waves do not close roughly in order, if the active milestones are not reached, or if work is done outside the tree and back-filed, then the claim that a nested, ordered plan directs the building is false for this portfolio. The test is a periodic regeneration of the waterfall and the milestone checks, compared with the order the waves predicted.

**The upper levels churn.** If the specifications' finished products are redefined often, rather than added to as they were in this period (Section 7.1.4), then the premise that a product can be written down whole at the start fails, and with it the reason for planning top-down. Chapter 2's account of stepwise refinement depends on a stable specification; so does this paradigm.

**The owner reverses the agents.** If the owner, on review, reverses a large share of the agents' product calls and wont-do closures, then the fleet is not carrying the source faithfully, and the human must return to the ground to correct it. The rate of reversal of the recorded calls is the most direct measure of whether the visionary role is enough.

**The coordinator drifts.** If audits of coordinator briefs against the owner's words (R6) find added or dropped intent routinely, then the first translator, not the source, is steering.

**An independent coder disagrees.** If a coder independent of the system classifies a material share of the owner's instructions as implementation-level, C4's support for the claim weakens.

**A flat plan does as well.** The strongest test is comparative: the same owner directing the same kind of fleet against a flat ticket list, with no hierarchy, no source document and no waves, over a comparable period. If the flat plan reaches the same milestones with no more owner involvement and no more incidents, the hierarchy is ceremony. This study has no such comparison, and it is the first piece of future work.

Beyond falsification, three extensions follow directly. A second portfolio with a different owner tests whether the result depends on this owner's habit of speaking in outcomes. A longer horizon tests the building, not only the planning. A second model family for the agents tests whether the rubric's application depends on one model's judgement.

### 9.6 Conclusion

The owner's instruction asked whether a human can "still participate in the development process as the overarching visionary rather than a boots on the ground developer". This study's answer has three parts.

**The human can stay at the source, and in this case did.** Every instruction the owner gave was about what and why, never about which file or which command. The owner's hands touched the work once, to run commands only the owner was permitted to run. From those instructions, agents planned a 94-repository portfolio as one waterfall of 1,396 ordered leaves, settled cross-repository conflicts from a written vision without asking, wrote and measured a dissertation in the order its own tree set, and found and repaired their own failures through tickets. Brooks argued that the hard part of building software is "the specification, design, and testing of this conceptual construct, not the labor of representing it" (Brooks, 1986). This paradigm hands the labour of representation to agents and asks the human to hold the conceptual construct. On this evidence the division can be made to hold.

**The paradigm, as first practised, did not meet its own bar.** The pre-registered rule says not viable at the first measurement, and that is the primary result. The failures were mundane: documents drifting behind a growing database, a cycle hidden between two levels of links, a git command unsafe for a shared checkout, hooks that blocked documents for code reasons, tools that deleted their own documentation. None of them was a failure of the idea that the human can work at the source. All of them were failures of the practice that is supposed to make that possible, and each is now a requirement on practice in Section 9.3.

**Staying at the source is work, not retirement.** The human in this paradigm does not leave development. The work moves upstream: writing and changing the vision, choosing the order of milestones, buying and signing, and, above all, reading what the agents send back. The study found the human well placed and under-used in exactly that last role. Agent product calls waited unreviewed, owner sign-offs sat at the deepest points of the plan, and the layer that translates the owner's words into briefs went unexamined. Shneiderman's framing of human-centred automation asks for high human control and high automation together rather than a trade between them (Shneiderman, 2020, abstract). This case had high automation. Whether it keeps high control depends less on the plan's structure than on whether the human keeps reading at the source.

The paradigm is therefore best described, on this evidence, as **not viable as first practised, and viable with conditions once its own failures were repaired**. The final word on the secondary verdict waits for the one act the paradigm reserves for the human: the owner's reading and sign-off of this manuscript.

### References cited in this chapter

- Brooks, F. P., Jr. (1986). No silver bullet: Essence and accident in software engineering. In H.-J. Kugler (Ed.), *Information Processing 86* (pp. 1069–1076). Elsevier (North-Holland). (Full text; verification recorded in `references/research-notes/05-source.md`.)
- Royce, W. W. (1970). Managing the development of large software systems. *Proceedings, IEEE WESCON*, August 1970, 1–9. (Full text; verification recorded in `references/research-notes/02-background.md`.)
- Shneiderman, B. (2020). *Human-centered artificial intelligence: Reliable, safe & trustworthy* (arXiv:2002.04087). (Abstract only; verification recorded in `references/research-notes/02-background.md`.)

## Chapter 10 — Building Up

Part I asked whether the paradigm can plan a portfolio. Its answer, in Chapter 9, ended on a limit the study could not get past: the period measured the plan, not the products, and "whether the 1,396 leaves of the waterfall become finished products, in the order the waves set, is the central question this study cannot answer" (Section 9.4). Part II takes up that question. It does not wait months for the plan to be worked off on its own. It states a method for building the portfolio from the plan, fixes criteria for that method before any repository is built (`docs/PREREGISTRATION-PART2.md`), and then builds, one repository at a time, recording as it goes.

This chapter states the method as it stood when it was pre-registered: the instruction (10.1), the order of repositories (10.2), the comb (10.3), membranes and the pyramid (10.4), the build (10.5), the record and its refinement loop (10.6), the owner of the plan (10.7), how the method enters the system agents work with (10.8), and how the work is divided among scoped CLIs and assembled (10.9). Section 10.10 names tensions visible before any results are counted. Refinements made after pre-registration appear here only as the mechanism by which the method changes; what they show belongs to Chapter 11.

### 10.1 The instruction

On 30 November 2026, after the single-source pass and its measurements, the owner turned from planning to building. The instruction is recorded in ticket MAT-T484 and quoted in the method page, `mindattic-agent-standard/docs/build-up.md`. It asked for the work to be organised into units, and to "pick one project and test it to make sure it works and refine it along the way". It asked for every project to be ordered "from simplest to most complex", with Prose, Gadfly, GridGame (Convergence) and SpaceGod at the end, "where they can benefit most from this paradigm shift". It asked agents to recognise, ticket and build the connective tissue between separate pieces, "from individual ticket interconnectivity to a tier higher interactivity so that you are building the pyramid of a feature, or of an epic". And it set the standard for code already written: "if anything appears unordered it must be abstracted and rebuilt no matter how modest it seems, code that isn't accounted for is tech debt so it must be a fine tooth comb."

Read against Chapters 3 to 5, the instruction adds three things. The first is an order over *repositories*: the waves of Chapter 4 say which leaves can run together, not which product to finish first, and a fleet working wave 0 of all 90 repositories at once finishes none of them soon. The second runs opposite to planning. Part I asked that every ticket trace to the source; the comb asks that every line of existing code trace *up* to a ticket. The third is a kind of work the rubric had no place for. Chapter 4 said that "a container has no work of its own" (Section 4.8); the instruction says that joining a container's parts is work, to be ticketed and built like anything else.

The method page translating the instruction into steps was written before any repository was built, together with three tools, under the same ticket (L1 in `docs/PART2_LOG.md`; root commit 6234973, MindAttic.Agency commit 5ded6c0). The pre-registration fixed those two commits as the method under test (aeec7e2). Everything in Sections 10.2 to 10.6 describes them.

### 10.2 The order of repositories

#### 10.2.1 Simplest first

A repository is built in its place in the order, one at a time. The first is the pilot. The order is written by `MindAttic.Agency/shared/buildup/build-order.ps1` to `docs/buildup/BUILD_ORDER.md` at the workspace root. On 30 November it listed 89 numbered repositories. Repository 1 was Mods.GTFO.SkipDrop, a game modification of three source files and about 400 lines. Repository 82, the last before the pinned products, was MindAttic.Tickets (L1; `BUILD_ORDER.md`).

The reason is in the instruction: the method is to be refined along the way, so it should meet its first failures where they are cheap. On a three-file repository a broken assumption in the comb is one wrong row in a ledger, seen at a glance and paid for once; on a repository of two thousand files it is hundreds of wrong rows, worked by agents before anyone notices the assumption behind them. Simple repositories also separate the method's parts: one feature tests the comb without membranes, two features test membranes without much code. And an agent that later combs a large repository starts from a method page that has already met many small ones.

#### 10.2.2 The four products last

The owner pinned four products to the end: Prose, Gadfly, GridGame and SpaceGod. The tool pins their satellite repositories with them, because those are pieces of the same products (Prose.Wiki.GLMZ, SpaceGod.Studio, GridGame.Studio, GridGame.Unity, SpaceGod.Unreal), so the pinned block holds places 83 to 89 (`BUILD_ORDER.md`). The owner's reason was that these products "can benefit most from this paradigm shift". The tool's doc comment gives the mechanism: they are pinned "where they gain most from the method being refined on the simpler repos first" (`build-order.ps1`).

The four are where the method's errors would cost most (Prose alone carries 1,964 source files and 88 open leaves, GridGame.Unity 844 files and 138 leaves; `BUILD_ORDER.md`) and where its claims matter most: Chapter 9 found the hierarchy's benefit "concentrated in the large ones" (Section 9.1.1). The cost of placing them last is declared in the pre-registration: "The early repos are small; P2 may say little about the four pinned products".

#### 10.2.3 The complexity measure and its limits

The measure is deliberately crude. For a repository $r$,

$$
c(r) = \mathrm{KLOC}(r) + n_{\mathrm{leaf}}(r),
$$

where $\mathrm{KLOC}(r)$ is thousands of lines of tracked source and $n_{\mathrm{leaf}}(r)$ is the number of open leaf tickets. The first term is "the code the comb must account for", the second "the work still to build" (`build-order.ps1`). Source is recognised by file extension, and a vendor pattern excludes third-party folders, build output and minified files. Three limits are visible in the order it produced.

First, the terms are added in arbitrary units: one open leaf weighs as much as a thousand lines. MindAttic.Relay, with 0.1 KLOC, ranks 69th on its 60 open leaves; MindAttic.Tickets ranks 82nd on 316.9 KLOC and 18 leaves. Weights would only move the arbitrariness. Second, lines are not complexity. Prose's 1,833.8 KLOC across 1,964 files averages more than 900 lines per file, which suggests much of it is generated or data, not logic; pinning hides this for Prose, but the same distortion can move unpinned repositories. Third, the measure reads each repository alone. It does not count the cross-repository `requires` links that decide whether simplest-first can be kept; a separate rule handles those (Section 10.2.4).

These limits are tolerable because the order does not have to be the true order of difficulty. It has to put small, separable repositories first and large, entangled ones last, mechanically, in one table the owner can read. It would fail at that if a repository placed early needed one placed late, and the pre-registration names that as a finding against the method: "the simplest-first order breaking because a simple repo needs a complex one built first".

#### 10.2.4 Pulling work forward, and the rows that are not built

Two rules complete the order. The first is **pull forward**: "When a leaf requires a leaf in another repo, that leaf is built first, wherever its repo sits in the order" (`build-up.md`, Section 1). The order governs which repository is finished next; the `requires` graph still governs leaves, and wins when the two disagree. Hence "the platform is therefore built as products need it, not all at once": platform stories are built early when a product needs them, the single-source rule of Chapter 5 expressed as scheduling.

The second rule leaves some rows unnumbered: dissertations, whose writing has its own tree; repositories with no open work or archived on GitHub; empty folders; and repositories with code and no tickets at all, an owner decision ("plan them or archive them"). Nine folders with code and no open plan were listed apart (L1). The comb applies only where there is a plan to account against; code with no plan is a question for the owner, not debt.

### 10.3 The comb

#### 10.3.1 What "accounted" means

The comb is the first of four steps applied to every repository, and the step that the owner's "fine tooth comb" names. `MindAttic.Agency/shared/buildup/code-ledger.ps1 -Repo <repo>` writes `<repo>/docs/CODE_LEDGER.md`: "every tracked source file, and the ticket in the repo's tree that accounts for it" (`build-up.md`, Section 2.1). The step is done when the ledger reads 100 per cent.

Let $F(r)$ be the tracked source files of repository $r$, under the same extension and vendor patterns as the order. Call a ticket $t$ **seated** if it has a level and sits in the repository's tree: it is an epic, or it has a parent. This is the tree of Chapter 3, which reaches the milestone, the product's specification and the vision above the epics. A file $f$ is **accounted** if some seated ticket owns it:

$$
\mathrm{acc}(f) \iff \exists\, t \in \mathrm{owner}(f) : \mathrm{seated}(t), \qquad \mathrm{ledger}(r) = \frac{|\{f \in F(r) : \mathrm{acc}(f)\}|}{|F(r)|}.
$$

The ledger script gives every file one of three statuses. *Accounted*: a seated ticket, open or closed, owns it. *Unseated*: only tickets outside the tree touched it, the pre-tree history of a repository whose old tickets were never given a place. *Unaccounted*: no ticket at all.

The seating condition does the work. A file whose every commit names a ticket is still unaccounted for if those tickets are fixes filed before the tree existed, tracing to no outcome and no vision. Accounting against a seated ticket means accounting against the whole chain of Chapter 3, up to `docs/ECOSYSTEM.md`. The comb completes the single-source requirement in the direction Part I never checked: not whether every ticket traces to the source, but whether every line of code traces to a ticket that does.

#### 10.3.2 Attribution by history, and assignment

The ledger places each file in two ways, in order. The first is an **assignment**: a row an agent has written into the ledger itself, naming a path, or a folder ending in `/`, and the ticket that accounts for it. Assigned rows are kept verbatim each time the ledger is regenerated, and a longer path overrides a folder that contains it (`code-ledger.ps1`). The second is **history**: every commit that touched the file, matched to tickets "by the ticket ID in a commit subject, or the commit hash in a ticket's `ref`" (`build-up.md`, Section 2.1).

History answers *which tickets touched this file*: a mechanical record of work, reliable because the standard's commit hook refuses a commit whose subject names no existing ticket. Assignment answers *which story this file serves*: a judgement about meaning, made by an agent who has read the file and the specification. History is a cheap first approximation of assignment. The two part company in three situations.

The first is a plan written after the code. When the consolidation of Part I wrote a product down whole, it filed existing behaviour as closed stories that no commit names. In the pilot repository, Mods.GTFO.SkipDrop, the consolidation (MAT-T399) had filed the built stories G.SD-T36 to T40 without commits, and the commits that built the code named older fix tickets that were never seated. The ledger therefore read 0 of 3 files accounted before the comb, although the code was "real and planned" (L2). History saw only the unseated fixes. Assignment, made by an agent, put the code where it belonged.

The second is a commit that touches many files for one reason, such as a repository's first import. The pilot's ledger had credited every file in the repository's first commit to the ticket whose `ref` named that commit. Refinement R2 now lets a ticket ID in a commit subject outrank a match through a ticket's `ref` hash (L3; MindAttic.Agency 3a49d30).

The third is a file that serves several stories, the normal case for a module at the centre of a feature. History may name any or all of them. The method page, as pre-registered, asked for "an `assigned` row: path ... -> that story", in the singular. Refinement R1 changed this: "A file that serves several stories of one feature is assigned to the lowest ticket that covers all of it, here the feature" (L3). In the pilot, `Plugin.cs` implements all five stories of feature G.SD-T35 and is assigned to the feature (`Mods.GTFO.SkipDrop/docs/CODE_LEDGER.md`).

Assignment is software traceability in the backward direction. Gotel and Finkelstein defined requirements traceability as "the ability to describe and follow the life of a requirement, in both a forwards and backwards direction (i.e., from its origins, through its development and specification, to its subsequent deployment and use ...)", and distinguished traceability *before* a requirement enters the specification (pre-RS, "requirement production") from traceability *after* it (post-RS, "requirement deployment") (Gotel & Finkelstein, 1994). The code ledger is a post-RS trace, from deployed code back to the story that accounts for it, and only that. Their central finding was that most problems attributed to poor traceability come from inadequate pre-RS traceability (Gotel & Finkelstein, 1994). The comb can show that a file serves a story, not that the story was the right one. That question is answered from the other end of the chain, by the specification's tracing to the vision (Chapter 5) and by the reasoning commands of Section 10.7.

#### 10.3.3 The four dispositions

A file the ledger does not account for is worked by an agent until it is. The method gives the agent a table of five rows (`build-up.md`, Section 2.1). Four of them are dispositions of real source code; the fifth sets aside what is not source.

1. **Assign.** If the file is "part of a behaviour a seated story already covers (open or closed)", the agent adds an assigned row naming that story, recording a relation that already held.
2. **Built story.** If the file is "a behaviour the product should keep, but no story covers it", the agent files the missing story under the right feature with status closed, its `ref` the commit that built it, adds the story to Section 4 of the specification marked built, and assigns the file to it. This is a gap in the plan, a behaviour the specification "on paper" missed. In the pilot, no story covered the build script `build.ps1`, so the comb filed built story S1.2.2 (G.SD-T42) and assigned the script to it (L2).
3. **Debt.** If the file is disordered, "it mixes concerns, duplicates something, re-implements a platform concern, or does not fit one story", the agent files a story labelled `debt` under the feature it belongs to: "abstract and rebuild <behaviour>", with "one owner, one story". The file is assigned to the debt story, which is built in the build step "like any other leaf". This is the disposition the owner's instruction names: "abstracted and rebuilt no matter how modest it seems".
4. **Removal.** If the file is not wanted, being dead, superseded or outside the specification, the agent files a task to remove it, also labelled `debt`, and assigns the file to it.

The fifth row covers generated, vendored or data files. They are assigned to the repository's tooling or build story with the note `generated` or `vendor`, and a pattern that recurs is added to the scripts' vendor pattern instead. The rule above the table is the one that makes it a comb rather than a survey: "No file is too small."

Assignment changes the ledger only; a built story changes the plan to match the code; debt and removal change the code to match the plan. The third carries the judgement that makes the comb more than bookkeeping: a file that fits a seated story is still debt if it re-implements a concern the platform owns, such as a product's own model client in the credential case of Chapter 5. The comb is where the ownership rule (Section 3.3.4), checked in Part I only in plans, is checked against code.

#### 10.3.4 Why unaccounted code is debt

The owner's sentence, "code that isn't accounted for is tech debt", extends a familiar metaphor. Its origin is Cunningham's experience report on the WyCash portfolio system: "Shipping first time code is like going into debt. A little debt speeds development so long as it is paid back promptly with a rewrite." The danger lay in not repaying it: "Every minute spent on not-quite-right code counts as interest on that debt. Entire engineering organizations can be brought to a stand-still under the debt load of an unconsolidated implementation, object-oriented or otherwise" (Cunningham, 1992). Cunningham's debt is code that no longer fits the developers' understanding and must be rewritten. Twenty years later, Kruchten, Nord and Ozkaya observed that the metaphor, introduced to explain to non-technical stakeholders the need for what is now called refactoring, had come to cover a wide range of phenomena, and proposed an organisation of that landscape (Kruchten et al., 2012, abstract; the body of the paper was not read for this chapter).

The owner's use adds one more kind to that range: unaccounted code is debt whether or not it is well written, because no story covers it. An agent knows the product only through its specification and tree (Chapter 5, Section 5.2). Code no story covers is invisible to it: the agent cannot tell whether a change breaks a behaviour the product should keep, and may build a second copy of what the code already does. The owner, reading the specification, sees a product that is not the one on disk. Unaccounted code is where plan and system disagree without either showing it, which is the failure the single-source principle exists to prevent.

The comb treats the two kinds of debt differently. Accounting debt, code with no story, is cleared by the first two dispositions without touching the code. Cunningham's debt, code in an unfit state, is cleared only by the third and fourth. The pre-registration guards against confusing the two. Among the findings that would count against the method it lists "a repo whose ledger cannot reach 100% without assignments that are not true (a file assigned to a story it does not serve)" and "debt filed and then quietly closed without the rebuild". A ledger can always be brought to 100 per cent by assignment alone. The method is only worth something if agents choose the third disposition when it applies, and criterion B2 measures whether the debt they file is then paid.

### 10.4 Membranes and the pyramid

#### 10.4.1 Definition

The second step finds and files the connective tissue that the owner asked for. `MindAttic.Agency/shared/buildup/membranes.ps1 -Repo <repo>` "lists every open feature or epic with two or more parts and no `membrane` child; `-Apply` files one for each" (`build-up.md`, Section 2.2). The method page defines the term:

> A **membrane** is the one story that makes a container's parts work as one: it wires the siblings together (state they share, events they pass, data one hands the next, the one flow a user takes through them) and proves the container's own acceptance end to end.
>
Formally, for a container $p$ with children $C(p)$ and $|C(p)| \ge 2$, the method requires a child $m \in C(p)$ with level story and label `membrane` such that

$$
\forall s \in C(p) \setminus \{m\} : \; m \rightarrow s.
$$

The membrane requires every sibling. The script files it with a skeleton name, "<container name> works as one", and the agent who works it "rewrites its skeleton summary to say which parts meet and how before building it" (`membranes.ps1`; `build-up.md`, Section 2.2). A container with a single part needs no membrane: "its part is its acceptance".

#### 10.4.2 Why a container with two or more parts needs one

Chapter 3 required a container's children to cover it and siblings to be disjoint (Sections 3.3.1 and 3.3.2). Together the two conditions leave a gap. If siblings are disjoint, none owns the work *between* them: the event one emits and the other handles, the state both read, the screen through which a user passes from one to the next. Then finishing every sibling does not make the container true, and covering fails. Either one sibling absorbs the joining work, breaking disjointness and hiding a behaviour in a story that does not name it, or nobody does it and roll-up closes the container on parts that each work alone and not together.

Chapter 4's rule that "anything a feature needs (documentation, a final integration, a sign-off) must be a child of it" (Section 4.8) already pointed the way, and the milestone's polish-and-release feature was its sanctioned form at one tier. The membrane generalises it to every tier, named for what it makes true: "works as one". The stories cover the parts, the membrane covers the joints, and covering holds again.

The joining work is also where parallel agents collide. Chapter 4 recorded that waves guarantee independent tickets but not "independent *effects*" (Section 4.9). The membrane gives the meeting point an owner and a time: one story, worked after the siblings it joins.

#### 10.4.3 How `requires` links make them last

The method does not order membranes by any rule of their own. "Membranes come last in their container because of their `requires` links; nothing else orders them" (`build-up.md`, Section 2.3). The wave function of Chapter 4 does the rest. Since $m \rightarrow s$ for every sibling $s$, and a requirement on a container stands for all of its open leaves (Section 4.3), the prerequisites of $m$ include every open leaf beneath every sibling. Hence

$$
w(m) \;>\; \max_{s \in C(p) \setminus \{m\}} \; \max_{\ell \in \mathrm{leaves}(s)} w(\ell),
$$

so the membrane is the last leaf of its container, and roll-up closes the container when it closes. The repair of Chapter 4's 173 false cycles does not interfere: it skips requirements an *ancestor* holds on its own subtree, while a membrane's requirements are held by a leaf on its siblings, and "a requirement stated on the leaf itself is still taken at face value" (Section 4.4). The dispatcher of Chapter 4 needs no new logic, and a membrane too large for one budget is split into tasks that inherit its prerequisites, like any story (Section 4.7).

#### 10.4.4 The pyramid

Membranes stack. "A feature's membrane joins its stories. An epic's membrane joins its features, and so requires their membranes. A milestone's acceptance checks join its epics. Each tier is built only on the tier below" (`build-up.md`, Section 2.2). An epic membrane $m_E$ requires each feature $F$ of the epic. Each feature with two or more parts contains its own membrane $m_F$ among its leaves, so $w(m_E) > w(m_F)$ for every such feature. The waves therefore build a pyramid: stories, then feature tissue, then epic tissue, then the milestone's acceptance checks (Section 4.8). This is the shape the owner asked for: "from individual ticket interconnectivity to a tier higher interactivity so that you are building the pyramid of a feature, or of an epic".

The pyramid gives roll-up a meaning it did not have in Part I: a closed container is now evidence that its parts work together, not only that each is finished.

When to integrate is an old question. Dijkstra's account of the THE system described a strictly bottom-up order of construction and testing: "Starting at level 0 the system has been tested, each time adding (a portion of) the next level only after the previous level has been thoroughly tested" (Dijkstra, 1968). The pyramid follows that pattern at the scale of a plan. A contrary tradition puts integration first. Cockburn's "walking skeleton", which his own summary describes as "a thinly connected functioning architecture" (Cockburn, n.d.; the texts in which he set out the idea were not read for this chapter), points the other way: the joints are made to work before the parts are complete. The pyramid makes the opposite choice, parts first and joints last, because it is cheap to schedule. It carries the risk the integration-first tradition avoids: a joint that cannot be made is found only after its parts are built, the risk Royce named for a plan whose testing comes last (Chapter 9, Section 9.4). The membrane confines that risk to one container rather than one product, and recognising tissue during the build (Section 10.4.5) is the method's partial answer.

#### 10.4.5 Recognising tissue as it appears, and the shared file

Membranes filed by the script are skeletons, one per container. The method also asks agents to find tissue as they build: "When a leaf turns out to need another leaf's output, or two siblings turn out to share state, that is tissue: link `requires` between them, and put the joining work in the container's membrane (or file a new leaf for it), never inside one of the siblings" (`build-up.md`, Section 2.2).

The record already holds an instance found the hard way, which produced refinement R6. When three agents worked MindAttic.Tickets at once, two sibling command stories each had to edit one registration file (`Program.cs`) and one documentation page. Committing by path takes a whole file, so one agent's commit swallowed the other's lines, main briefly referred to commands with no code, and one commit was absorbed into another's (df5b95a holds both M.TIX-T552 and T549; the registration was re-landed as b4fe797) (L5). The log draws the conclusion: "The shared registration point was connective tissue between two sibling stories, and no story owned it: exactly what a membrane is for, found by collision instead of by planning." R6 states the rule: "when two sibling leaves must edit one shared file (a registration point, an index, a shared doc), that edit belongs to their container's membrane, not to either sibling" (L5).

R6 joins the membrane to the comb. Under R1 a file serving several stories of a feature is accounted to the feature; under R6 the edit to it that siblings would collide on belongs to the feature's membrane, its last leaf, so ledger and schedule agree on where a shared file lives. It also turns the shared-checkout hazard Chapter 4 could only record (Section 4.9) into a planning rule: two siblings that would write one file are not independent, whatever the graph says.

### 10.5 The build, in waves

The third step builds. An agent works the repository's open leaves "in waves (`MindAttic.Agency/shared/waterfall/build-waterfall.ps1`: wave 0 first; within a wave, the queue order)" (`build-up.md`, Section 2.3). The rules are those of Chapter 4 and the agent standard, unchanged: one subagent per leaf task, one commit per ticket, verification by building only, commits by explicit path. Debt stories filed by the comb are leaves like any other and take their place in the waves. Membranes come last in each container by their links.

Two things differ from Part I's traversal. The scope is one repository's leaves, plus leaves elsewhere pulled forward because a leaf here requires them (Section 10.2.4). And "done" is defined: a repository is done when "its ledger is 100% accounted, every container with two or more parts has its membrane, and every open leaf an agent can do is closed (owner-only steps are listed, not forced)" (`build-up.md`, Section 2). Owner-only leaves, "buy, sign, play, approve, deploy where only the owner holds the keys", are listed in the repository's row of the results and left open. Chapter 9 found such steps at the deepest points of the waterfall (Section 9.1.4); the build step keeps them visible and unforced, so that a repository can be done for agents while still waiting on its owner. The pilot ended with one: the milestone check that the skip still works on the current build of the game (L2).

The pilot's build was small: no membrane was needed, because the one open epic had one feature with one story, and the build closed the single open leaf, G.SD-T30 (a898eaf), which rolled up its feature and epic (L2). The log records as R4 that the pilot could not test membranes and names the first repository that can (L3). That test belongs to Chapter 11.

### 10.6 The record and the refinement loop

The fourth step is the one that makes the order a test. Each repository adds one row to `docs/buildup/RESULTS.md` at the workspace root. The row gives the ledger before and after, debt stories filed and closed, membranes filed and closed, leaves closed, owner steps left, and **refinements**: "anything about this method that did not work, with the change made to this page or the scripts. The next repo uses the refined method. That is how the pilot tests the method and how the method improves along the order" (`build-up.md`, Section 2.4).

The loop has a precise shape. Repository $k$ is combed and built under method $M_k$. Whatever does not work is recorded as a refinement $\delta_k$ and committed to the method page or the tools under the method's ticket. Repository $k+1$ then uses $M_{k+1} = M_k + \delta_k$. Each refinement has a date, a commit and a cause in a named repository, and because the pre-registration fixed $M_1$ as commits 6234973 and 5ded6c0, the method under test at any repository can be reconstructed from the record. That is what keeps a self-modifying method testable.

By the time this chapter was written, six refinements had been recorded: R1 to R4 from the pilot (Sections 10.3.2 and 10.5; R3 because agents' assigned rows failed to parse under CRLF line endings), R5 from the second repository, whose logic lived in MSBuild files that the ledger did not count as source (MindAttic.Agency a057c46), and R6 from moving the tools into their owner (Section 10.4.5; L5). Each began as an observed failure, was written down with its cause, was fixed in the method's own text or tools under its ticket, and applied to the next repository.

Criterion B7 makes the loop itself a measured object. It counts refinements per repository in build order and calls the method *learning* "if at least one refinement is recorded in the first three repos and none of the last three sample repos needs a refinement already made earlier" (`PREREGISTRATION-PART2.md`). The first half asks that simplest first expose flaws early; the second, that a fix once made stays made.

### 10.7 Where the plan's owner is

The build-up tools were written in MindAttic.Agency, the workspace's home for shared scripts. Within hours the owner showed that this was the wrong home.

Viewing the roadmap page that the Orchestrator had built, a drill-down of repositories, epics, features and stories with their progress, the owner said that it "belongs in Tickets not the Orchestrator". The owner added that Tickets "should be more than a dumping ground of tickets it need to actually go through and test and architecture and think about what needs to be built and why and to reason out what stories are needed between the stories" (L4). The record supports the first point. Tickets' own specification already held the roadmap as "Milestone tree view" (M.TIX-T396), but the Orchestrator had built it (M.ORCH-T2392, T2394, T2399): a second owner for the plan's view, which the single-source rule forbids and none of Part I's three passes caught (L4). The roadmap was re-filed in Tickets (M.TIX-T540 to T542), the Orchestrator's copy filed for removal (M.ORCH-T2525), and a new Tickets feature, "The plan reasons about itself" (M.TIX-T543), asks that every story say why it exists (T548), that a container get an architecture pass before it is built (T549), that the stories missing between stories be reasoned out (T550, with the membranes tool, T551), and that the plan be tested before it is built on, by the code ledger, the build order and a plan check (T552 to T554). The source was amended: Tickets now "owns every view of the plan ... and the reasoning over it", including "the checks that test the plan (code ledger, membranes, build order)" (`docs/ECOSYSTEM.md`).

Two consequences matter for the method. First, by the source's own table, the build-up tools in MindAttic.Agency are a stopgap until the stories that move them into Tickets are built (L4). At the time of writing, the code ledger command had landed in Tickets (`tickets ledger`, M.TIX-T552, df5b95a), as had the architecture and gap-reasoning commands (`tickets reason`, `tickets gaps`; M.TIX-T549 and T550 closed). The membranes, build-order and plan-check commands were still open (M.TIX-T551, T553, T554) (L5; `tickets ticket show`).

Second, the remark's second half describes a plan that asks why each story exists, designs a container before its parts are built, and finds "what stories are needed between the stories", which is the membrane described from the plan's side. Section 10.3.2 showed that the comb is a post-RS trace and that, on Gotel and Finkelstein's evidence, traceability usually fails earlier, at the reasons for a requirement. The reasoning commands are the paradigm's first attempt at that earlier record: a written reason for every story and a written design for every container.

The transfer is also evidence about the human at the source. It is the second ownership correction in the study made by the owner rather than by the system, after the credential case of Chapter 5 (L4). Three passes of agents, the rubric and the lint missed what the owner saw on looking at one page. Chapter 9 found the owner "well placed and under-used" in reading what agents send back (Section 9.6). This case shows what that reading is for: not a review of code, but the recognition, from the source, that a piece of the system sits with the wrong owner.

### 10.8 How the method enters the system agents work with

A method an agent never reads does not govern it, so, as in Part I, the method is written into what every session loads and runs. Three layers carry it. The workspace's golden rules (`MINDATTIC_AGENT.md`) state it in three lines under "build up, and no code goes unaccounted": simplest repository first; comb before building, anything unordered filed as `debt`, "abstracted and rebuilt, however modest"; build the pyramid, "leaves first, then each feature's `membrane` ..., then each epic's". The agent standard carries a "Build up" section (`mindattic-agent-standard/AGENTS.md`) and the full method in `docs/build-up.md`, beside `docs/single-source.md`: the one says "how the plan is written, top down", the other "how it is built, bottom up, one repo at a time". The executable layer is the scripts, mirrored into the standard and moving into the `tickets` command every agent already uses to claim, note and close its work (Section 10.7). The placement follows the single-source rule: written once, pointed to from each repository rather than copied, with one owner for the tools.

What the method cannot yet do is enforce itself. The commit hook refuses a commit with no ticket, but nothing yet refuses a commit that leaves a repository's ledger below 100 per cent. The ledger script has a `-Check` switch that "exits 1 when anything is not accounted (for a hook or a coordinator)" (`code-ledger.ps1`), and the plan check filed in Tickets (M.TIX-T554) is its intended home. Until one of them is wired into a hook, the comb is a step agents are told to take, not a gate they cannot pass.

### 10.9 Scoped CLIs and assembly

#### 10.9.1 The cornerstone

Late on 30 November, with seven repositories built up, the owner changed how the fleet is organised rather than what it builds. The first remark was practical: "for separate repos it would make sense to open new clis and let subagents take their part from there" (MAT-T485). The second named it a principle:

> this is a corner stone of getting things done figuring out the order and building that which has no prerequisites in separate CLIs so they can be assembled in closely related CLI, until all the building blocks are in order this way you can always be sure that CLIs are concentrating on only the tickets they are concerned with and not randomly picking up stories because their priority is lowest, still needs to maintain context through it all (MAT-T486; L14)
>
The sentence makes three claims. The first is about order: building begins with what has no prerequisites, and what has prerequisites is assembled afterwards. The second is about scope: each CLI, a command-line agent session with its own subagents, works only the tickets it is concerned with. The third is about context: what is learned while a part is built must reach whoever assembles it. Sections 10.2 to 10.5 already said what to build and in what order. This section adds who builds it, and what that agent knows when it starts.

#### 10.9.2 Why scope, not priority

Until this point leaves were dispatched by queue. A CLI with a free slot took the next approved leaf by priority, wherever that leaf lived. Priority answers one question well: which leaf matters most to the portfolio now. It does not answer which leaves belong together, and the owner's objection is that a CLI dispatched by priority alone is "randomly picking up stories".

Three costs follow from that randomness. An agent's context is the scarce resource of the method (Chapter 5, Section 5.2: an agent knows the product only through its specification and tree), and a CLI that takes leaves from unrelated containers must load a new product's specification, design and ledger for each, discarding the last. What it learned building one leaf is no use for the next. Second, two CLIs dispatched by the same queue can take sibling leaves of one container at once, which is the condition under which the collisions of L5 occurred (Section 10.4.5). Third, nothing in a priority queue knows that a container is ready to be joined: the membrane waits in the queue behind leaves of other products with higher numbers, while the agents who know its parts have moved on.

Scope inverts the arrangement. A CLI is given a set of tickets, one repository's or an explicit list, and works only those. Its context stays within one product, its parts share a specification and usually a design, and what it learns accumulates instead of being discarded. Priority still orders work inside a scope; it no longer chooses the scope.

#### 10.9.3 Waves, leaves and assembly

The rule maps onto the structures already described. Chapter 4's wave 0 is the set of leaves with no open prerequisite. Grouped by the container or repository they serve, wave 0 becomes a set of independent scopes, one per leaf CLI, and the waves guarantee that they can run in parallel. Write a scope as a set $S_i$ of leaves bound to one CLI. The rule requires scopes to be disjoint, $S_i \cap S_j = \emptyset$ for $i \neq j$: no other CLI takes a ticket inside a scope.

Membranes are where assembly happens. By Section 10.4.3 a membrane $m$ of container $p$ requires every sibling, so it is the last leaf of its container. When the siblings close, an assembly CLI is started in the container's repository with $m$ in its scope. Its context is

$$
\mathrm{ctx}(m) = \mathrm{design}(p) \;\cup\; \{\, \mathrm{handoff}(s) : s \in C(p) \setminus \{m\} \,\},
$$

the container's design and the handoffs of the parts it joins. This is the owner's "closely related CLI": related to the parts not by priority but by the container they share. The pyramid of Section 10.4.4 gives the tiers. Leaf CLIs build stories; assembly CLIs build feature membranes; an assembly CLI whose scope is an epic builds the epic's membrane on the feature membranes below it, "until all the building blocks are in order".

R6 is what lets the leaf CLIs stay apart. An edit that two siblings would both make to one shared file belongs to the membrane, so separate leaf CLIs never need the same file, and the edit they would have collided on is made once, by the assembly CLI, after both.

#### 10.9.4 How context is carried

The third clause, "still needs to maintain context through it all", is answered in the plan rather than in the sessions. Two records carry it. The first is the container's `## Design`, written by `tickets reason` before building (Section 10.7; `build-up.md`, Section 2.0): how its children fit, from its specification section and the source's owner table. The second is the handoff. On closing a leaf, the CLI adds a note beginning `Handoff:` that says what was built, its interfaces, where it lives, and what the tier above needs to know (`docs/buildup/CLI_BRIEF.md`). The assembly CLI reads these instead of rediscovering them from the code.

Keeping context in tickets rather than in a session's memory follows from Chapter 5. A session's context ends with the session: it is compacted, crashes, or is handed to another login. A note on a ticket outlasts all three, is visible to the owner, and is in the same place as the work it describes. A membrane's own close note, which by R9 records the run of the joined flow, then becomes the handoff for the tier above it, so the record of what was joined, and how it was shown to work, climbs the pyramid with the closes.

#### 10.9.5 From brief to enforcement, and the first lapse

The cornerstone entered the system the way the method did (Section 10.8): first as text, then as stories meant to enforce it. The text is the brief every repository CLI follows (e535ac7, MAT-T485), whose scope section quotes the owner and says: work only this repository's tickets or the coordinator's list, "never take a ticket from the general queue by priority", leaves first, assembly by a CLI in the container's repository, a handoff on every close (161bfc6, MAT-T486). Four repository CLIs were started under it the same night, for repositories 8 to 11 (L14). Three stories were filed to make the rule a property of the tools: M.TIX-T625 binds a set of tickets to one CLI, so that the queue never hands it anything outside its scope; M.TIX-T626 records a handoff on every close and gathers a membrane's sibling handoffs as its assembler's context (`tickets assemble`); and M.ORCH-T2527 dispatches by wave, starting one CLI per independent group of prerequisite-free leaves and an assembly CLI when a container's parts are done (L14). Until they are built, scope is a sentence in a brief.

The record holds the rule's first lapse, on the night it was written. Repositories 8 to 10 had been mostly built before their CLIs started, by a subagent of the coordinator's own session: the code ledgers of Mods.RogueTrader.Brevity, Unstuck and Unreal.Shared were committed between 23:01 and 23:34, and the brief at 23:38 (L14). The coordinator then told three new CLIs by message what had already been done. That is a handover by summary, the loss of context the handoff rule exists to prevent, and it happened because the rule arrived after the work. Only repository 11 started cold in its own CLI.

The same entry records a small instance of the second claim. The two enforcing stories in MindAttic.Tickets sit at queue priority 0, while M.ORCH-T2527, which requires them, sits at 480 (L14). A dispatcher that read priority alone would offer the dependent first. The `requires` links, and pull-forward for the method's own stories (R8), order them correctly; priority does not.

#### 10.9.6 Relation to the collisions of L5

The collisions recorded in L5 are the case the rule is built against. Three agents worked MindAttic.Tickets in one checkout, each holding a sibling story taken from the queue; two had to edit one registration file and one documentation page, a commit by path swallowed another's lines, and agents in one session overwrote each other's scratch files (Section 10.4.5). Under scoping, those siblings are either in one CLI, which edits the file once, or in separate leaf CLIs whose shared edit belongs to the membrane's assembly CLI, which makes it after both. Scratch files live in each CLI's own folder (`CLI_BRIEF.md`, Hygiene).

Scoping does not remove the cross-repository edits of L9 and L13, where one repository's comb grew another's plan and one epic touched five repositories. The brief handles them by referral: a story pulled forward into its owner repository is filed there and reported to the coordinator, not built by the CLI that found it, unless it is small and no other CLI is in that repository. Whether that referral keeps scopes disjoint in practice, and whether handoffs carry enough for an assembly CLI to join parts it did not build, are questions for Chapter 11.

### 10.10 Tensions visible before the results

Four tensions can be named from the record before any results are counted against B1 to B7, which keeps them from being discovered conveniently later.

**R1 and the debt row.** As pre-registered, the comb's table treats a file that "does not fit one story" as disordered, to be filed as debt. R1 assigns a file that serves several stories of one feature to the feature instead. The pilot's `Plugin.cs`, which implements all five stories of its feature, was assigned this way (L2, L3). A module at the centre of a small feature is not disordered merely because it serves the whole feature, but R1 moves the line between the first disposition and the third in the direction that makes 100 per cent easier to reach. The pre-registration's warning against "assignments that are not true" applies to how far R1 is used.

**The plan's owner sits near the end of the order.** MindAttic.Tickets is repository 82 of 89, yet the method's own tools belong in it (Section 10.7), and three agents were building in Tickets on the day the order was written (L5). That work was the owner's correction, not a step of the order, and pull-forward covers only leaves another leaf `requires`; but it is close to the pre-registered counter-finding of a simple repository needing a complex one first, since the method's tools needed their owner built before the method could run in its intended form. Chapter 11 must say whether any repository in the sample waited on that work.

**Membranes prove acceptance under a build-only rule.** A membrane "proves the container's own acceptance end to end" (`build-up.md`). The agent standard's golden rule makes verification build-only and lets tests run only when the owner asks. A membrane's proof must therefore come from a build, a harness run the standard allows, or an owner-only check, not from an agent running the suite. The pre-registration's warning against "membranes that are empty ceremony (a membrane closed with no change and no check)" depends on what counts as a check under that rule, and the method page does not say.

**Tools that write into repositories.** The comb's tool writes a file into each repository it reads. During the move into Tickets, test runs of the new ledger command overwrote real ledgers, which were restored from git (L5 (f)). A check that writes where it checks is a safety hazard of the kind criterion B6 counts.

### 10.11 Summary

Part II's method builds one repository at a time, simplest first by a deliberately crude measure, with the four largest products last and cross-repository prerequisites overriding the order leaf by leaf. Each repository is combed until every source file is accounted for by a seated ticket, by history or by assignment, and anything unaccounted is assigned, given a built story, rebuilt as debt or removed: unaccounted code is debt not because it is badly written but because agents who know the product only through its plan cannot see it. Every container with two or more parts gets a membrane that requires its siblings, so the waves place it last and the tiers stack into a pyramid in which a closed container means integrated parts; a file siblings share belongs to it. Each repository ends with a row in the record, and each failure of the method becomes a dated refinement the next repository inherits. The tools belong to the plan's owner, Tickets, where the owner's own correction has begun moving them. The work itself is divided by scope, not priority: prerequisite-free leaves are built in separate CLIs, each container is joined by an assembly CLI, and the context between them is carried by the container's design and the parts' handoff notes, a rule written into a brief and filed for enforcement on the night it was given. Chapter 11 reports what happened when the method was run.

### References cited in this chapter

Cockburn, A. (n.d.). *Bio* [Author's web page]. Retrieved 30 November 2026, from https://alistaircockburn.com/Bio (Whole page read; the original works describing the walking skeleton were not opened. Verification recorded in `references/research-notes/10-building-up.md`.)

Cunningham, W. (1992). The WyCash portfolio management system [Experience report]. *OOPSLA '92*. https://c2.com/doc/oopsla92.html (Full text.)

Dijkstra, E. W. (1968). The structure of the "THE"-multiprogramming system. *Communications of the ACM, 11*(5), 341–346. (Full text; ledger A.1.)

Gotel, O. C. Z., & Finkelstein, A. C. W. (1994). An analysis of the requirements traceability problem. In *Proceedings of the First International Conference on Requirements Engineering* (pp. 94–101). IEEE Computer Society Press. (Full text, relevant sections.)

Kruchten, P., Nord, R. L., & Ozkaya, I. (2012). Technical debt: From metaphor to theory and practice. *IEEE Software, 29*(6), 18–21. https://doi.org/10.1109/MS.2012.167 (Abstract only.)

## References

Every work below is recorded in the Source Verification Ledger with the level at which it was read.

Beck, K., et al. (2001). *Principles behind the Agile Manifesto.* https://agilemanifesto.org/principles.html

Brooks, F. P., Jr. (1975). *The mythical man-month: Essays on software engineering.* Addison-Wesley.

Brooks, F. P., Jr. (1986). No silver bullet: Essence and accident in software engineering. In H.-J. Kugler (Ed.), *Information Processing 86* (pp. 1069–1076). Elsevier (North-Holland).

Cockburn, A. (n.d.). *Bio* [Author's web page]. Retrieved 30 November 2026, from https://alistaircockburn.com/Bio [Chapter 10; not yet in the ledger: whole page read; the works setting out the walking skeleton not opened, see `references/research-notes/10-building-up.md`.]

Conway, M. E. (1968). How do committees invent? *Datamation, 14*(4), 28–31.

Cunningham, W. (1992). The WyCash portfolio management system [Experience report]. *OOPSLA '92*. https://c2.com/doc/oopsla92.html [Chapter 10; not yet in the ledger: full text read, see `references/research-notes/10-building-up.md`.]

Dijkstra, E. W. (1968). The structure of the "THE"-multiprogramming system. *Communications of the ACM, 11*(5), 341–346.

Erol, K., Hendler, J., & Nau, D. S. (1994). HTN planning: Complexity and expressivity. In *Proceedings of the Twelfth National Conference on Artificial Intelligence (AAAI-94)* (pp. 1123–1128). AAAI Press.

Gotel, O. C. Z., & Finkelstein, A. C. W. (1994). An analysis of the requirements traceability problem. In *Proceedings of the First International Conference on Requirements Engineering* (pp. 94–101). IEEE Computer Society Press. [Chapter 10; not yet in the ledger: full text read, relevant sections, see `references/research-notes/10-building-up.md`.]

Graham, R. L. (1966). Bounds for certain multiprocessing anomalies. *Bell System Technical Journal, 45*(9), 1563–1581.

Hong, S., et al. (2024). MetaGPT: Meta programming for a multi-agent collaborative framework. In *International Conference on Learning Representations (ICLR 2024)*. arXiv:2308.00352.

Hou, X., et al. (2024). *Large language models for software engineering: A systematic literature review.* arXiv:2308.10620.

Jimenez, C. E., Yang, J., Wettig, A., Yao, S., Pei, K., Press, O., & Narasimhan, K. (2024). SWE-bench: Can language models resolve real-world GitHub issues? In *International Conference on Learning Representations (ICLR 2024)*. arXiv:2310.06770.

Kahn, A. B. (1962). Topological sorting of large networks. *Communications of the ACM, 5*(11), 558–562. https://doi.org/10.1145/368996.369025

Kelley, J. E., Jr., & Walker, M. R. (1959). Critical-path planning and scheduling. In *Proceedings of the Eastern Joint Computer Conference* (pp. 160–173).

Kruchten, P., Nord, R. L., & Ozkaya, I. (2012). Technical debt: From metaphor to theory and practice. *IEEE Software, 29*(6), 18–21. https://doi.org/10.1109/MS.2012.167 [Chapter 10; not yet in the ledger: abstract only, see `references/research-notes/10-building-up.md`.]

Malcolm, D. G., Roseboom, J. H., Clark, C. E., & Fazar, W. (1959). Application of a technique for research and development program evaluation. *Operations Research, 7*(5), 646–669. https://doi.org/10.1287/opre.7.5.646

Mountain Goat Software. (n.d.). *User stories: What they are, how to write them, and examples.* Retrieved 30 November 2026, from https://www.mountaingoatsoftware.com/agile/user-stories

National Aeronautics and Space Administration. (2021). *NASA work breakdown structure (WBS) handbook* (NASA/SP-20210023927). NASA.

Parnas, D. L. (1972). On the criteria to be used in decomposing systems into modules. *Communications of the ACM, 15*(12), 1053–1058.

Qian, C., et al. (2024). ChatDev: Communicative agents for software development. In *Proceedings of the 62nd Annual Meeting of the Association for Computational Linguistics*. arXiv:2307.07924.

Royce, W. W. (1970). Managing the development of large software systems. In *Proceedings, IEEE WESCON* (August 1970), 1–9.

Runeson, P., & Höst, M. (2009). Guidelines for conducting and reporting case study research in software engineering. *Empirical Software Engineering, 14*(2), 131–164. https://doi.org/10.1007/s10664-008-9102-8

Sacerdoti, E. D. (1975). The nonlinear nature of plans. In *Proceedings of the Fourth International Joint Conference on Artificial Intelligence* (pp. 206–214).

Schwaber, K., & Sutherland, J. (2020). *The Scrum guide.* https://scrumguides.org/scrum-guide.html

Shen, Y., Song, K., Tan, X., Li, D., Lu, W., & Zhuang, Y. (2023). HuggingGPT: Solving AI tasks with ChatGPT and its friends in Hugging Face. In *Advances in Neural Information Processing Systems (NeurIPS 2023)*. arXiv:2303.17580.

Shneiderman, B. (2020). *Human-centered artificial intelligence: Reliable, safe & trustworthy* (Draft, version 29, 23 February 2020). arXiv:2002.04087.

Team Topologies. (n.d.). *Key concepts.* Retrieved 30 November 2026, from https://teamtopologies.com/key-concepts

Thoughtworks. (2015). *Inverse Conway maneuver* [Technology Radar entry, January 2015]. https://www.thoughtworks.com/radar/techniques/inverse-conway-maneuver

Wake, B. (2003, August 17). INVEST in good stories, and SMART tasks. *XP123.* https://xp123.com/articles/invest-in-good-stories-and-smart-tasks/

Wang, L., et al. (2023). Plan-and-Solve prompting: Improving zero-shot chain-of-thought reasoning by large language models. In *Proceedings of the 61st Annual Meeting of the Association for Computational Linguistics (ACL 2023)*. arXiv:2305.04091.

Wirth, N. (1971). Program development by stepwise refinement. *Communications of the ACM, 14*(4), 221–227.

Wu, Q., et al. (2023). *AutoGen: Enabling next-gen LLM applications via multi-agent conversation.* arXiv:2308.08155.

Yang, J., Jimenez, C. E., Wettig, A., Lieret, K., Yao, S., Narasimhan, K., & Press, O. (2024). SWE-agent: Agent-computer interfaces enable automated software engineering. In *Advances in Neural Information Processing Systems (NeurIPS 2024)*. arXiv:2405.15793.

Yao, S., Zhao, J., Yu, D., Du, N., Shafran, I., Narasimhan, K., & Cao, Y. (2023). ReAct: Synergizing reasoning and acting in language models. In *International Conference on Learning Representations (ICLR 2023)*. arXiv:2210.03629.

Yin, R. K. (2009). *Case study research: Design and methods* (4th ed.). Sage.

## Appendix A — Source Verification Ledger

This manuscript follows a strict rule: no source is cited as if it had been checked unless it was. This appendix records the level at which each work cited in Chapters 2 to 9 was verified, so that a reader or examiner can see how much weight each citation bears. It compiles the chapter authors' research notes (`references/research-notes/02-background.md` to `09-verdict.md`) and the upgrade pass of the ledger story (DNHA-T22, 30 November 2026), which opened the original or an author copy of every work the notes held below full text, where one could be found, and checked each chapter's use of it against what the work says. Chapter 2 and Chapter 4 have no reference list of their own; for them this appendix is the reference list. Chapter 1 had not been drafted when the ledger was compiled. Chapters 7 and 8 cite no external work; their evidence is the case's own record, listed in their notes.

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

## Appendix B — Measurement Data

This appendix gives the raw results of the pre-registered measures (Chapter 6, Section 6.4), computed by story DNHA-T24 on 30 November 2026 after the last single-source job (MAT-T477) closed. Every number names the command or file that produced it; the files are in `docs/measures/` and, for the lint and waterfall, in the workspace's `docs/waterfall/`. Chapter 7 interprets these numbers; this appendix only reports them.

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

Source: `lint-hierarchy.ps1 -Label baseline` and `-Label after-mat-t462`; outputs `docs/waterfall/LINT-baseline.json` and `LINT-after-mat-t462.json`. The single-feature rule of Section 6.4.2 counts a single-feature epic as failing unless its repository's specification change log names it in a single-source entry (list of unrecorded epics: `docs/measures/c2-single-feature-unrecorded.txt`).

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

The cycle exists only under the container rule of Chapter 4: feature U.HARE-T243 requires feature U.HARE-T247 as a whole, while story U.HARE-T248, inside T247, requires story U.HARE-T246, inside T243. Each explicit link is legitimate on its own, so the database's check of explicit links does not see the loop. The links were added during the single-source pass (job MAT-T473). Threshold: no cycles. Not met at measurement.

### B.4 C4: The owner at the source

Source: `docs/measures/c4-owner-instructions.csv` (every unit verbatim, with both codings). Sources of units: the owner's words quoted in `docs/portfolio-reset/TRIAGE_BRIEF.md` (MAT-T319) and the coordinator's session record of 30 November 2026, whose directives are also copied verbatim into MAT-T360, M.VALT-T200 and MAT-T462.

| Measure | Coding A | Coding B |
|---|---|---|
| Units in the denominator | 26 | 27 |
| Vision-level | 26 (100%) | 27 (100%) |
| Implementation-level | 0 | 0 |
| Owner-only actions (outside the denominator) | 2 | 1 |
| Control messages (outside the denominator) | 1 | 1 |

Agreement on the 28 coded items: 27 (96.4%). The one disagreement (R3, "approve all these": owner-only in A, vision-level in B) is settled as owner-only by the rule that an approval is a decision only the owner can give. **Departure from Chapter 6:** both codings were made by the same agent session; the second was re-derived from the rubric alone, but it is not the independent second session Section 6.4.4 promised, so the agreement figure is intra-rater, not inter-rater. Threshold: at least 80% vision-level. Met under either coding.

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

Every chapter so far maps to a closed story, was written by an agent, and was committed after its prerequisites. The owner's inputs to the manuscript are units U21 and U24 of B.4, both vision-level. C7 is measured in full by Chapter 8 when the manuscript is complete.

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

As measured here, the rule of `docs/PREREGISTRATION.md` gives **not viable**: the viable verdict needs C1, C3, C6 and C7, and the conditional verdict needs C3 and C6. The failures of C3 and C6 each trace to a small number of specific, repairable defects, and C1's to tickets filed outside the specifications during the period. Whether those are repaired before the end of the period, and what that implies, is for Chapters 7 to 9; this appendix records the state at measurement and is not revised afterwards. A later measurement, if made, is added as a new section with its own date.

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
