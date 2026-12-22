# Associative and Divergent Thinking in Large Language Models: A Survey

**English** · [简体中文](README.zh-CN.md)

[![Papers](https://img.shields.io/badge/paper_index-182_references-blue)](assets/papers.md) [![Methods](https://img.shields.io/badge/method_families-5-purple)](assets/methods.md) [![Snapshot](https://img.shields.io/badge/literature_snapshot-2026--12--14-green)](#news)

![](Images/divider.svg)

**How can a model offer more choices while meeting the same requirements?** This survey looks at the connections models make, the alternatives they generate and the options that survive selection.

How could you cool a classroom without electricity? Both sets below contain six valid proposals. **(a)** offers six ways to block sunlight. **(b)** also uses ventilation and evaporative cooling. If the school cannot install shades, only the second set gives it another way forward.

![Two sets of six valid proposals cover one and three cooling mechanisms respectively.](Images/fig01_classroom_cooling.png)

**Associative thinking** connects the draft in a chimney to airflow in a classroom, suggesting vents at different heights. Moving from “How else could we shade the windows?” to “What else could cool the room?” illustrates **divergent thinking**.

## News

**December 22, 2026** · Updated the figures, study comparisons and [numbered references](assets/papers.md). The narrative review covers selected studies available through **December 14, 2026**.

[182 references](assets/papers.md) · [17 method comparisons](assets/methods.md) · [19 evaluation resources](assets/benchmarks.md) · [8 figures](assets/figures.md)

## Contents

| Section | In this section |
| --- | --- |
| [Manuscript resources](#manuscript-resources) | [Figures](assets/figures.md) · [Citation data](assets/papers.json) · [Literature search and statistics](#literature-search-and-statistics) |
| [Task families](#task-families) | Semantic association, analogical transfer, conceptual combination, open-ended ideation and multi-path problem solving |
| [Methods and papers](#methods-and-papers) | [Prompt guidance](#prompt-guidance) · [Knowledge retrieval](#knowledge-retrieval) · [Candidate exploration](#candidate-exploration) · [Feedback refinement](#feedback-refinement) · [Model intervention](#model-intervention) |
| [Benchmarks](#benchmarks) | [Benchmark index](assets/benchmarks.md) · [Evaluation and findings](#evaluation-and-findings) |
| [Comparative analysis](#within-study-comparisons) | [Response convergence](#response-convergence) · [Validity, coverage and retention](#validity-coverage-and-retention) · [Within-study comparisons](#within-study-comparisons) |
| [Applications](#applications) | Research assistance, creative content, interactive planning and co-creation |
| [Open questions](#open-questions) | [Contributing](#contributing) · [Citation](#citation) |

## Manuscript resources

The survey asks three questions.

1. **RQ1** · Which differences between valid answers matter for the task?
2. **RQ2** · How can models generate and retain more distinct alternatives under the same constraints?
3. **RQ3** · How should we compare diversity at a common quality threshold and resource budget?

![Sections II through VII cover tasks, methods, evaluation, comparisons, applications and open questions.](Images/fig03_survey_taxonomy.png)

[Figures 1–8](assets/figures.md) · [BibTeX](assets/references.bib) · [JSON](assets/papers.json) · [Counts by year](assets/year-counts.csv)

The [index](assets/papers.md) follows the manuscript’s reference numbers. Each JSON record links a reference number to its BibTeX key and the sections that cite it. Optional library tags describe the local catalog.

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

When valid answers repeat, vary the sources or branch over strategies. When answers violate a constraint, use feedback to guide repair. If a pool already contains several good options, compare selectors on that pool first.

[Compare interventions, costs and baselines across 17 studies](assets/methods.md)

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
| [Turning Up the Heat: Min-p Sampling for Creative and Coherent LLM Outputs](https://proceedings.iclr.cc/paper_files/paper/2025/hash/afa5f124e36bed5cc2125067005d43f5-Abstract-Conference.html) | 2025 |
| [Quality Diversity through Human Feedback: Towards Open-Ended Diversity-Driven Optimization](https://proceedings.mlr.press/v235/ding24h.html) | 2024 |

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
| [Diverse Preference Optimization](https://arxiv.org/abs/2501.18101) | 2025 |
| [Context-Aware Intrinsic Reward for LLM Exploration](https://arxiv.org/abs/2612.16560) | 2026 |

## Benchmarks

These 19 entries follow Section IV. The two I-RAVEN-X studies use symbolic and textual inputs respectively.

| Resource | Task | Assessment | Limit of interpretation |
| --- | --- | --- | --- |
| [LWOW](https://www.nature.com/articles/s41597-025-05156-9) | Association | Association frequencies | Lexical norms |
| [CDAT](https://aclanthology.org/2026.findings-eacl.138/) | Association | Contextual novelty | Depends on appropriateness |
| [DAT](https://doi.org/10.1073/pnas.2022340118) | Association | Word-set separation | No linking task |
| [DRAT](https://doi.org/10.48550/arXiv.2605.13450) | Association | Filtered associations | All-anchor fit unverified |
| [VASR](https://ojs.aaai.org/index.php/AAAI/article/view/25096) | Visual analogy | Image selection | Given alternatives |
| [KiVA](https://proceedings.iclr.cc/paper_files/paper/2025/file/435cce71b4007699041dfffa4f034079-Paper-Conference.pdf) | Analogy | Stage accuracy | Transfer scored separately |
| [CARV](https://proceedings.colm.cc/paper_files/paper/2026/hash/557a20663907ed637c2807f608d5bec2-Abstract-Conference.html) | Analogy | Target caption accuracy | Encoder errors unresolved |
| [I-RAVEN-X (symbolic)](https://proceedings.mlr.press/v284/camposampiero25a.html) | Analogy robustness | Rule perturbations | Conditions vary jointly |
| [I-RAVEN-X (text)](https://doi.org/10.1177/29498732261419316) | Analogy generalization | Attribute and answer scores | True attributes supplied |
| [CreativeMashup](https://escholarship.org/uc/item/4fj0m0cw) | Conceptual combination | Interpretation by stage | Generation assessed separately |
| [Vibe Blending](https://openaccess.thecvf.com/content/CVPR2026/papers/Yang_Vibe_Spaces_for_Creatively_Connecting_and_Expressing_Visual_Concepts_CVPR_2026_paper.pdf) | Visual combination | Hybrid preference | Shared attribute varies by pair |
| [NoveltyBench](https://proceedings.colm.cc/paper_files/paper/2025/hash/a6a066fb44f2fe0d36cf740c873b8890-Abstract-Conference.html) | Open generation | Distinct useful outputs | Prompt-dependent variation |
| [Infinity-Chat](https://proceedings.neurips.cc/paper_files/paper/2025/hash/754d5a526a5ee5a47220664a0eb92751-Abstract-Datasets_and_Benchmarks_Track.html) | Open generation | Within- and cross-model similarity | Provider mix affects overlap |
| [GuessBench](https://arxiv.org/abs/2506.00814) | Creative understanding | Concept guessing accuracy | Understanding only |
| [LiveIdeaBench](https://www.nature.com/articles/s41467-026-70245-1) | Ideation | Panel ratings per keyword | Feasibility rated by models |
| [IDEAFix](https://doi.org/10.48550/arXiv.2606.00875) | Ideation | Fluency, diversity, novelty | Study-specific fluency |
| [CreativityPrism](https://openreview.net/forum?id=3pfsQcEtNC) | Cross-domain | Quality, novelty, diversity | Task-specific rankings |
| [MUTATE](https://arxiv.org/abs/2605.28465) | Multi-path | Completed catalog paths | Action variation alone insufficient |
| [ALPS](https://arxiv.org/abs/2608.15979) | Formal construction | Formal validity checks | Single solution sufficient |

## Evaluation and findings

### Response convergence

Ten answers can express only a few ideas. Across four models and three test sets, [Tang et al.](https://arxiv.org/abs/2612.03587) found an average of **1.01–2.81 valid semantic clusters per ten direct samples**. In a separate experiment with 100 samples per task at temperature 2.0, the three largest clusters accounted for 66.5% of responses on average. Raising the temperature above 2.0 increased semantic distance while validity fell sharply.

![Figure 2 shows valid clusters, cumulative shares, the temperature trade-off and utility by model size.](Images/fig02_convergence.png)

### Validity, coverage and retention

| Stage | What to record | Example from Figure 6 |
| --- | --- | --- |
| Check each answer | Record every attempt, including repeats and failures. Apply the same acceptance rule throughout. | Seven of eight attempts pass. |
| Count valid categories | At budget B, **K<sub>B</sub>** counts distinct categories among valid answers. Divide by the total number of valid categories only when that inventory is known. | The seven valid answers span three categories. |
| Inspect the shortlist | **R<sub>keep</sub>** is the fraction of observed valid categories that survive selection. Compare selectors on the same pool with the same number of slots. | Keeping s₁ and s₂ preserves 2/3 of the categories. Keeping s₁ and s₄ preserves 1/3. |

![Figure 6 traces eight attempts through screening and selection and shows how to log the search.](Images/fig06_evaluation_protocol.png)

When no answer passes, the retained count is zero and the ratio is undefined. Report how many inputs were excluded from the mean. Count a rewrite that introduces a new category as another generation step.

**The decision determines the categories.** In Figure 1(a), all six devices provide shade. For a retrofit, two project beyond the facade and four cover the window opening. Keeping the awning and canopy preserves the only cooling mechanism but just one of the two installation options.

### Within-study comparisons

- **Scientific ideas.** On [LiveIdeaBench](https://www.nature.com/articles/s41467-026-70245-1), switching Claude-3.7-Sonnet to thinking mode raised originality from 7.81 to 8.06 and model-rated feasibility from 5.46 to 5.70. Fluency, which measures differences among ideas for the same keyword here, fell from 7.80 to 7.48.
- **Selected proposals.** [AlphaIdeaBench](https://arxiv.org/abs/2610.33644) rates selected proposals on 100 tasks using a 1–5 scale. SciMON led on method novelty (3.95) but scored 1.47 on scenario novelty. The same model generated and judged proposals, so its preferences may have influenced the scores.
- **Arithmetic.** On [Game of 24](https://arxiv.org/abs/2608.30345), Qwen3-8B returned 16 outputs per problem. Against repeated sampling at T = 1, APTS raised coverage from 61.79% to 69.13% and lowered mean correctness from 95.59% to 94.45%. Against T = 1.5, it improved both measures.
- **Cost.** At 16 outputs, APTS took 3.97 seconds longer per problem. At a matched token budget, repeated sampling produced 29 answers. The coverage lead narrowed from 7.34 to 1.32 percentage points and APTS finished 1.29 seconds sooner. Correctness for the 29-answer baseline was unreported.
- **Interactive planning.** On [MUTATE](https://arxiv.org/abs/2605.28465), Base, EscapeAgent and ReDNA with Claude Sonnet 4.6 completed 30, 37 and 41 of 56 paths, averaging 26.9, 43.9 and 32.8 steps respectively.
- **Selection.** [Tree of Thoughts](https://proceedings.neurips.cc/paper_files/paper/2023/hash/271db9922b8d1f4dd7aaef84ed5ac703-Abstract-Conference.html) found solutions to seven of 20 crosswords. Its default selector returned correct solutions for four. The gap counts puzzles solved, leaving the number of strategies unknown.

[Figure 7 compares the original scales](assets/figures.md#figure-7-within-study-comparisons) · [Figure 8 traces failure and recovery](assets/figures.md#figure-8-failure-and-recovery)

## Applications

| Setting | Practical question | Selected reading |
| --- | --- | --- |
| Scientific research assistance | A signal declines. How would you test instrument drift and a change in the sample separately? | [Blind expert review](https://proceedings.iclr.cc/paper_files/paper/2025/hash/ea94957d81b1c1caf87ef5319fa6b467-Abstract-Conference.html) · [SciMON](https://aclanthology.org/2024.acl-long.18/) |
| Creative content generation | Does a proposed combination survive the transition from concept to finished image? | [CreativeMashup](https://escholarship.org/uc/item/4fj0m0cw) · [CreBench](https://ojs.aaai.org/index.php/AAAI/article/view/39962) |
| Problem solving and interactive planning | Can the agent still reach the goal if a resource required by its preferred plan disappears? | [MUTATE and ReDNA](https://arxiv.org/abs/2605.28465) |
| Interactive co-creation | Does recombining more references yield a wider range of sketches? Who proposed, revised and chose each design? | [CreativeConnect](https://doi.org/10.1145/3613904.3642794) · [Design fixation study](https://doi.org/10.1145/3613904.3642919) |

Overlap across authors also matters. In an [argumentative writing experiment](https://proceedings.iclr.cc/paper_files/paper/2024/hash/02dec8877fb7c6aa9a79f81661baca7c-Abstract-Conference.html), essays written with InstructGPT were less diverse than unaided essays. The difference was concentrated in model-contributed text.

## Open questions

- **Fixed quality standards.** Which gains in diversity persist when the acceptance threshold changes?
- **Alignment and homogenization.** Can assistance improve individual pieces of writing while making different authors sound more alike?
- **Attribution and constraints.** How can collaborators track who contributed an idea or changed a constraint?
- **Identifying distinct strategies.** When do two valid solutions use genuinely different mechanisms, even if their wording or intermediate steps differ?
- **Repairing or switching.** Which failure signals justify another attempt on the same path, and which warrant exploring a new strategy?
- **Transfer across tasks and modalities.** Does recognizing a relation in one setting help a model apply it correctly in another?
- **Decision value of diversity.** Under a fixed budget, when does generating an additional category of candidates improve the final choice?

## Contributing

To suggest a paper or correct an entry, open a pull request with the primary paper link. Identify the relevant task or method and briefly describe what the experiment measures.

## Citation

Bibliographic details and BibTeX will be added when the public citation is available.
