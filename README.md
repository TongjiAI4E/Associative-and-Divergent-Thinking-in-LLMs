# Associative and Divergent Thinking in Large Language Models: A Survey

**English** · [简体中文](README.zh-CN.md)

[![Papers](https://img.shields.io/badge/paper_index-37_resources-blue)](assets/papers.md) [![Methods](https://img.shields.io/badge/method_families-5-purple)](assets/methods.md) [![Snapshot](https://img.shields.io/badge/literature_snapshot-2026--11--01-green)](#news)

![](Images/divider.svg)

Welcome to the companion repository for **Associative and Divergent Thinking in Large Language Models**! This collection brings together research papers, benchmarks and survey figures on language and multimodal models. Start with the [selected papers](assets/papers.md), find a [benchmark](assets/benchmarks.md) for your task, or download the [full bibliography](assets/references.bib) and use the [search script](scripts/collect-papers.ps1) to extend it.

How could you cool a classroom without electricity? Ask a model for six ideas and it might suggest awnings, blinds, curtains and three other ways to block the sun. All six meet the brief, but they draw on a single principle. Another list might include a fan and an air conditioner, both of which need electricity. The right-hand panel shows six workable ideas spanning three mechanisms: shading the windows, moving air through the room and using evaporation to carry heat away.

Moving from “How else could we shade the windows?” to “What else could cool the room?” illustrates **divergent thinking**: exploring a problem in several directions to generate distinct possibilities. To assess that ability here, we can ask how many of the six proposals meet the constraint and how many cooling mechanisms those valid proposals cover.

![Three sets of six classroom cooling ideas. From left to right, six valid ideas cover one mechanism, three valid ideas cover three mechanisms, and six valid ideas cover three mechanisms.](Images/fig01_problem_1127.png)

## News

**Authors:** To be added · **Survey PDF / preprint:** Link forthcoming  
**Literature snapshot:** November 1, 2026

[Paper index](assets/papers.md) · [Method index](assets/methods.md) · [Benchmark index](assets/benchmarks.md)

## Contents

| Section | In this section |
| --- | --- |
| [Manuscript resources](#manuscript-resources) | [Figures](assets/figures.md) · [Citation data](assets/papers.json) · [Literature search and statistics](#literature-search-and-statistics) |
| [Task families](#task-families) | Semantic association, analogical transfer, conceptual combination, open-ended ideation and multi-path problem solving |
| [Methods and papers](#methods-and-papers) | [Prompt guidance](#prompt-guidance) · [Knowledge retrieval](#knowledge-retrieval) · [Candidate exploration](#candidate-exploration) · [Feedback refinement](#feedback-refinement) · [Model intervention](#model-intervention) |
| [Benchmarks](#benchmarks) | [Benchmark index](assets/benchmarks.md) · [Evaluation and findings](#evaluation-and-findings) |
| [Applications](#applications) | Research assistance, creative content, interactive planning and co-creation |
| [Open questions](#open-questions) | [Contributing](#contributing) · [Citation](#citation) |

## Manuscript resources

![How the survey connects tasks, methods, applications and evidence](Images/fig03_1201.png)

*Survey map. Follow the candidate-exploration branch for the five method families, grouped by where each intervenes. The other branches connect those methods to tasks, applications and evaluation evidence.*

[Browse the seven manuscript figures](assets/figures.md) · [Download the cited bibliography](assets/references.bib) · [Explore the citation data](assets/papers.json) · [View counts by year](assets/year-counts.csv)

The bibliography contains 163 distinct citation keys used in the manuscript, in first-citation order. The JSON records include the sections citing each work and the bibliographic fields supplied in the source. For 61 records, a unique normalized title match in the local paper catalog adds its library ID, evidence role and category. The 37-link reading index below is a shorter selection.

### Literature search and statistics

The [search terms](assets/keywords.csv) cover the five task families. They are suggested queries for extending the collection. Run the following commands from the repository root in PowerShell 7.

~~~powershell
# Count works by bibliographic year in the manuscript.
./scripts/year-counts.ps1

# Retrieve up to ten Crossref candidates per query and save the deduplicated results.
./scripts/collect-papers.ps1 -PerQuery 10 | Set-Content -Encoding utf8 candidates.json

# Check local Markdown file references.
./scripts/check-links.ps1
~~~

Review candidates for task relevance before adding them to the bibliography. The annual counts describe works cited by this survey.

## Task families

| Task | What counts as a candidate? | What makes alternatives distinct and valid? |
| --- | --- | --- |
| Semantic association | A response to a cue, or a word set | A cue–response link must fit the prompt. For word sets, semantic dispersion measures a different property. |
| Analogical transfer | A source-to-target mapping and its application | A valid transfer preserves the relevant roles or transformation when applied to a new target. |
| Conceptual combination | An interpretation or an artifact combining source concepts | The elements must form a coherent combination. Producing an artifact requires a separate check. |
| Open-ended ideation | A proposal answering a brief | Proposals may differ in framing, mechanism, or theme. Relevance and feasibility depend on the brief. |
| Multi-path problem solving | A strategy or complete trajectory | Each route must reach the goal. An equivalence rule determines when two valid routes count separately. |

## Methods and papers

The five families describe where a method intervenes. A single system can use several. For example, SciMON retrieves scientific literature and revises ideas against it. The papers below include both direct evaluations of alternatives and studies of mechanisms that can support exploration.

### Prompt guidance

Change the starting point by reframing a brief, eliciting analogies, or decomposing the task. In design ideation, the initial example can itself become a source of fixation.

| Paper | Year |
| --- | ---: |
| [IDEAFix: Evaluation Framework for Creative Defixation Prompting in LLMs](https://doi.org/10.48550/arXiv.2606.00875) | 2026 |
| [Enhancing Creativity in Large Language Models through Associative Thinking Strategies](https://doi.org/10.48550/arXiv.2405.06715) | 2024 |
| [Large Language Models as Analogical Reasoners](https://proceedings.iclr.cc/paper_files/paper/2024/hash/4990dad2c1696224de42573d0222554a-Abstract-Conference.html) | 2024 |
| [Self-Discover: Large Language Models Self-Compose Reasoning Structures](https://arxiv.org/abs/2402.03620) | 2024 |

### Knowledge retrieval

Bring in a source, relation, or past attempt that the model can use to develop a different proposal. In scientific ideation, inspect how the retrieved work supports the proposed connection.

| Paper | Year |
| --- | ---: |
| [SciMon: Scientific Inspiration Machines Optimized for Novelty](https://aclanthology.org/2024.acl-long.18/) | 2024 |
| [NOVA: An Iterative Planning Framework for Enhancing Scientific Innovation with Large Language Models](https://aclanthology.org/2025.findings-acl.1099/) | 2025 |
| [MIR: Methodology Inspiration Retrieval for Scientific Research Problems](https://aclanthology.org/2025.acl-long.1390/) | 2025 |
| [ResearchAgent: Iterative Research Idea Generation over Scientific Literature with Large Language Models](https://aclanthology.org/2025.naacl-long.342/) | 2025 |

### Candidate exploration

Sample complete proposals or branch from intermediate states. Search can uncover alternatives, while pruning and final selection determine which ones survive.

| Paper | Year |
| --- | ---: |
| [Verbalized Sampling: How to Mitigate Mode Collapse and Unlock LLM Diversity](https://proceedings.mlr.press/v306/zhang26hy.html) | 2026 |
| [Tree of Thoughts: Deliberate Problem Solving with Large Language Models](https://proceedings.neurips.cc/paper_files/paper/2023/hash/271db9922b8d1f4dd7aaef84ed5ac703-Abstract-Conference.html) | 2023 |
| [Graph of Thoughts: Solving Elaborate Problems with Large Language Models](https://arxiv.org/abs/2308.09687) | 2023 |
| [Answer Probing-Guided Search for Diverse Solution Exploration of LLMs](https://arxiv.org/abs/2608.30345) | 2026 |
| [Beyond One Path: Evaluating and Enhancing Divergent Thinking in Interactive LLM Agents](https://arxiv.org/abs/2605.28465) | 2026 |

### Feedback refinement

Revise a candidate using a critique, a tool result, or another agent’s draft. Evaluating the revised answer and recording discarded alternatives answer different questions.

| Paper | Year |
| --- | ---: |
| [Self-Refine: Iterative Refinement with Self-Feedback](https://proceedings.neurips.cc/paper_files/paper/2023/hash/91edff07232fb1b55a505a9e9f6c0ff3-Abstract-Conference.html) | 2023 |
| [CRITIC: Large Language Models Can Self-Correct with Tool-Interactive Critiquing](https://proceedings.iclr.cc/paper_files/paper/2024/hash/fef126561bbf9d4467dbb8d27334b8fe-Abstract-Conference.html) | 2024 |
| [Breaking Mental Set to Improve Reasoning through Diverse Multi-Agent Debate](https://openreview.net/pdf/d67d70de207899a21f78262107dd3b5ec2d940b6.pdf) | 2025 |
| [Large Language Models Cannot Self-Correct Reasoning Yet](https://proceedings.iclr.cc/paper_files/paper/2024/hash/8b4add8b0aa8749d80a34ca5d941c355-Abstract-Conference.html) | 2024 |

### Model intervention

Change the training examples, optimization objective, internal representations, or generation architecture. Strategy coverage and single-answer performance can respond differently to the same intervention.

| Paper | Year |
| --- | ---: |
| [Reasoning Path Divergence: A New Metric and Curation Strategy to Unlock LLM Diverse Thinking](https://doi.org/10.48550/arXiv.2510.26122) | 2025 |
| [All Roads Lead to Rome: Incentivizing Divergent Thinking in Vision-Language Models](https://openaccess.thecvf.com/content/CVPR2026/html/Tian_All_Roads_Lead_to_Rome_Incentivizing_Divergent_Thinking_in_Vision-Language_CVPR_2026_paper.html) | 2026 |
| [CreativityNeuro: Steering Language Model Weights to Improve Divergent Thinking and Reduce Mode Collapse](https://proceedings.colm.cc/paper_files/paper/2026/hash/8edb116d5b288b6a9bba4c16ab647702-Abstract-Conference.html) | 2026 |
| [Reinforcing the Diffusion Chain of Lateral Thought with Diffusion Language Models](https://proceedings.neurips.cc/paper_files/paper/2025/hash/dffd1c523512e557f4e75e8309049213-Abstract-Conference.html) | 2025 |

## Benchmarks

Choose a resource by its observation unit. The last column identifies what a score leaves open.

| Resource and paper | Task | What is scored | Interpretation |
| --- | --- | --- | --- |
| [LWOW](https://www.nature.com/articles/s41597-025-05156-9) | Association | Association frequencies | Lexical norms |
| [DAT](https://doi.org/10.1073/pnas.2022340118) | Association | Word-set separation | No linking task |
| [DRAT](https://doi.org/10.48550/arXiv.2605.13450) | Association | Filtered associations | All-anchor fit unverified |
| [KiVA](https://proceedings.iclr.cc/paper_files/paper/2025/file/435cce71b4007699041dfffa4f034079-Paper-Conference.pdf) | Analogy | Stage accuracy | Transfer scored separately |
| [CARV](https://proceedings.colm.cc/paper_files/paper/2026/hash/557a20663907ed637c2807f608d5bec2-Abstract-Conference.html) | Analogy | Target caption accuracy | Encoder errors unresolved |
| [I-RAVEN-X, Camposampiero et al.](https://proceedings.mlr.press/v284/camposampiero25a.html) | Analogy robustness | Rule perturbations | Symbolic inputs |
| [I-RAVEN-X, Hersche et al.](https://doi.org/10.1177/29498732261419316) | Analogy generalization | Attribute and answer scores | Text inputs |
| [CreativeMashup](https://escholarship.org/uc/item/4fj0m0cw) | Conceptual combination | Interpretation by stage | Generation assessed separately |
| [GuessBench](https://arxiv.org/abs/2506.00814) | Creative understanding | Concept guessing accuracy | Understanding only |
| [LiveIdeaBench](https://www.nature.com/articles/s41467-026-70245-1) | Ideation | Panel ratings per keyword | Feasibility untested |
| [IDEAFix](https://doi.org/10.48550/arXiv.2606.00875) | Ideation | Fluency, diversity, novelty | Study-specific fluency |
| [CreativityPrism](https://openreview.net/forum?id=3pfsQcEtNC) | Cross-domain | Quality, novelty, diversity | Task-specific rankings |
| [MUTATE](https://arxiv.org/abs/2605.28465) | Multi-path | Completed catalog paths | Action variation alone insufficient |
| [ALPS](https://arxiv.org/abs/2608.15979) | Boundary: formal construction | Formal validity checks | Single solution sufficient |

## Evaluation and findings

| Observation unit | Question to ask | What to record |
| --- | --- | --- |
| Individual candidate | Does this idea or solution satisfy the task? | Acceptance rule, relevance, feasibility or correctness, and the reference corpus used to judge novelty |
| Candidate collection | How many distinct valid directions did the model produce? | Sample count, invalid and repeated outputs, equivalence rule, and number of valid categories |
| Exploration and selection | Where did a promising alternative emerge or disappear? | Branches explored, pruning and selection decisions, failed attempts, recovery steps, and generation and verification costs |

**Three within-study comparisons illustrate why the choice of measure matters.**

- **Solution coverage.** On Game of 24, Qwen3-8B produced 16 outputs per problem. APTS raised Cov@16 from 0.6179 with repeated sampling to 0.6913, while Acc@16 fell from 0.9559 to 0.9445. Equal output counts still allow different token and verification costs. [Paper](https://arxiv.org/abs/2608.30345)
- **Idea quality.** On LiveIdeaBench, Claude-3.7-Sonnet in thinking mode received higher originality (8.06 vs. 7.81) and feasibility ratings (5.70 vs. 5.46), alongside lower fluency (7.48 vs. 7.80). Feasibility here is a panel judgment. [Paper](https://www.nature.com/articles/s41467-026-70245-1)
- **Interactive paths.** On MUTATE, ReDNA with Claude Sonnet 4.6 found 41 of 56 catalogued paths, compared with 30 for the base agent. Mean steps rose from 26.9 to 32.8, and action originality fell from 2.764 to 2.616. [Paper](https://arxiv.org/abs/2605.28465)

The survey assigns evidence roles to individual experiments. **Target observations** directly assess associations, mappings, combinations, ideas, or strategies. **Supporting mechanisms** demonstrate operations such as search or revision. **Boundary diagnostics** test prerequisites such as recognition or formal validity. A paper can play several roles. For instance, CreativeMashup evaluates both identifying a visual combination and generating one. [Paper](https://escholarship.org/uc/item/4fj0m0cw)

## Applications

| Setting | Practical question | Selected reading |
| --- | --- | --- |
| Scientific research assistance | Which proposed hypotheses have literature support and a testable prediction? | [Blind expert review](https://proceedings.iclr.cc/paper_files/paper/2025/hash/ea94957d81b1c1caf87ef5319fa6b467-Abstract-Conference.html) · [SciMON](https://aclanthology.org/2024.acl-long.18/) |
| Creative content generation | Does a proposed combination survive the transition from concept to finished image? | [CreativeMashup](https://escholarship.org/uc/item/4fj0m0cw) · [CreBench](https://ojs.aaai.org/index.php/AAAI/article/view/39962) |
| Problem solving and interactive planning | Can the agent complete an alternative route after its first strategy fails? | [MUTATE and ReDNA](https://arxiv.org/abs/2605.28465) |
| Interactive co-creation | Do references help a designer explore new concepts, or anchor sketches to the first example? | [CreativeConnect](https://doi.org/10.1145/3613904.3642794) · [Design fixation study](https://doi.org/10.1145/3613904.3642919) |

## Open questions

- **Identifying distinct strategies.** When do two valid solutions use genuinely different mechanisms, even if their wording or intermediate steps differ?
- **Repairing or switching.** Which failure signals justify another attempt on the same path, and which warrant exploring a new strategy?
- **Transfer across tasks and modalities.** Does recognizing a relation in one setting help a model apply it correctly in another?
- **Decision value of diversity.** Under a fixed budget, when does generating an additional category of candidates improve the final choice?

## Contributing

To suggest a paper or correct an entry, open a pull request with the primary paper link. Identify the relevant task or method and briefly describe what the experiment measures.

## Citation

Bibliographic details and BibTeX will be added when the public citation is available.


