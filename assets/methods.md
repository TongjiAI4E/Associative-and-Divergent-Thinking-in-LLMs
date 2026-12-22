# Method families

[English](../README.md) · [简体中文](../README.zh-CN.md)

Section III groups methods by where they change generation or selection. Several systems combine interventions. For example, SciMON retrieves related studies and uses them to revise an idea.

## Intervention and cost by study

The 17 comparisons below use each study’s own baseline. The cost column identifies what takes resources, without assigning a common price across studies.

| Study | Intervention | Target | Main cost | Comparison |
| --- | --- | --- | --- | --- |
| [IDEAFix (framework)](https://doi.org/10.48550/arXiv.2606.00875) | Prompt | Design ideation | Prompt sweeps | Defixation prompt conditions |
| [SciMON](https://aclanthology.org/2024.acl-long.18/) | Retrieval, Feedback | Scientific ideas | Retrieval and revision | Random vs. retrieved few-shot examples |
| [NOVA](https://aclanthology.org/2025.findings-acl.1099/) | Retrieval, Feedback | Scientific ideas | Iterative retrieval | Planning and retrieval variants |
| [Min-p](https://proceedings.iclr.cc/paper_files/paper/2025/hash/afa5f124e36bed5cc2125067005d43f5-Abstract-Conference.html) | Exploration | Sampling diversity | Token filtering | Truncation rules at varying temperatures |
| [Verbalized Sampling](https://proceedings.mlr.press/v306/zhang26hy.html) | Prompt, Exploration | Response diversity | Sampling | Number of candidates per request |
| [ExpDecode](https://arxiv.org/abs/2612.03587) | Prompt, Exploration, Model/data | Diversity and utility | Prototype learning and sampling | Direct sampling and concept prompts at matched output counts |
| [APTS](https://arxiv.org/abs/2608.30345) | Exploration | Valid solution coverage | Search and probes | Representation for branch selection |
| [ReDNA](https://arxiv.org/abs/2605.28465) | Exploration, Feedback | Completed alternative paths | Interaction and sampling | Reflection alone vs. full ReDNA |
| [QDHF](https://proceedings.mlr.press/v235/ding24h.html) | Exploration, Feedback | Behavioral diversity | Similarity judgments | Learned vs. hand-crafted descriptors |
| [DivPO](https://arxiv.org/abs/2501.18101) | Model/data | Response diversity | Pair construction | Preference selection rules |
| [CaIR](https://arxiv.org/abs/2612.16560) | Model/data | Rollout diversity | Auxiliary model | Training with and without intrinsic reward |
| [DMAD](https://openreview.net/pdf/d67d70de207899a21f78262107dd3b5ec2d940b6.pdf) | Exploration, Feedback | Procedural alternatives | Drafts and debate | Debate with vs. without solution traces |
| [MUPO](https://openaccess.thecvf.com/content/CVPR2026/html/Tian_All_Roads_Lead_to_Rome_Incentivizing_Divergent_Thinking_in_Vision-Language_CVPR_2026_paper.html) | Model/data | Reasoning output diversity | Rollouts and training | Group count at fixed rollout count |
| [RPD curation](https://doi.org/10.48550/arXiv.2510.26122) | Model/data | Diverse training solutions | Selection and training | Random replacement of problem or solution selection |
| [CreativityNeuro](https://proceedings.colm.cc/paper_files/paper/2026/hash/8edb116d5b288b6a9bba4c16ab647702-Abstract-Conference.html) | Model/data | Originality and utility | Calibration and deployment | Layers receiving the intervention |
| [ToT](https://proceedings.neurips.cc/paper_files/paper/2023/hash/271db9922b8d1f4dd7aaef84ed5ac703-Abstract-Conference.html) | Exploration | Search and selection | Branch expansion | Search with vs. without pruning |
| [Self-Refine](https://proceedings.neurips.cc/paper_files/paper/2023/hash/91edff07232fb1b55a505a9e9f6c0ff3-Abstract-Conference.html) | Feedback | Iterative revision | Repeated revision | Revision with vs. without feedback |

## Further reading

### Prompt guidance

Change the starting point by reframing a brief, eliciting analogies, or decomposing the task. In design ideation, the initial example can itself become a source of fixation.

- [IDEAFix: Evaluation Framework for Creative Defixation Prompting in LLMs](https://doi.org/10.48550/arXiv.2606.00875) (2026)
- [Enhancing Creativity in Large Language Models through Associative Thinking Strategies](https://doi.org/10.48550/arXiv.2405.06715) (2024)
- [Large Language Models as Analogical Reasoners](https://proceedings.iclr.cc/paper_files/paper/2024/hash/4990dad2c1696224de42573d0222554a-Abstract-Conference.html) (2024)
- [Self-Discover: Large Language Models Self-Compose Reasoning Structures](https://arxiv.org/abs/2402.03620) (2024)

### Knowledge retrieval

Bring in a source, relation, or past attempt that the model can use to develop a different proposal. In scientific ideation, inspect how the retrieved work supports the proposed connection.

- [SciMon: Scientific Inspiration Machines Optimized for Novelty](https://aclanthology.org/2024.acl-long.18/) (2024)
- [NOVA: An Iterative Planning Framework for Enhancing Scientific Innovation with Large Language Models](https://aclanthology.org/2025.findings-acl.1099/) (2025)
- [MIR: Methodology Inspiration Retrieval for Scientific Research Problems](https://aclanthology.org/2025.acl-long.1390/) (2025)
- [ResearchAgent: Iterative Research Idea Generation over Scientific Literature with Large Language Models](https://aclanthology.org/2025.naacl-long.342/) (2025)

### Candidate exploration

Sample complete proposals or branch from intermediate states. Search can uncover alternatives, while pruning and final selection determine which ones survive.

- [Verbalized Sampling: How to Mitigate Mode Collapse and Unlock LLM Diversity](https://proceedings.mlr.press/v306/zhang26hy.html) (2026)
- [Tree of Thoughts: Deliberate Problem Solving with Large Language Models](https://proceedings.neurips.cc/paper_files/paper/2023/hash/271db9922b8d1f4dd7aaef84ed5ac703-Abstract-Conference.html) (2023)
- [Graph of Thoughts: Solving Elaborate Problems with Large Language Models](https://arxiv.org/abs/2308.09687) (2023)
- [Answer Probing-Guided Search for Diverse Solution Exploration of LLMs](https://arxiv.org/abs/2608.30345) (2026)
- [Beyond One Path: Evaluating and Enhancing Divergent Thinking in Interactive LLM Agents](https://arxiv.org/abs/2605.28465) (2026)
- [Turning Up the Heat: Min-p Sampling for Creative and Coherent LLM Outputs](https://proceedings.iclr.cc/paper_files/paper/2025/hash/afa5f124e36bed5cc2125067005d43f5-Abstract-Conference.html) (2025)
- [Quality Diversity through Human Feedback: Towards Open-Ended Diversity-Driven Optimization](https://proceedings.mlr.press/v235/ding24h.html) (2024)

### Feedback refinement

Revise a candidate using a critique, a tool result, or another agent’s draft. Evaluating the revised answer and recording discarded alternatives answer different questions.

- [Self-Refine: Iterative Refinement with Self-Feedback](https://proceedings.neurips.cc/paper_files/paper/2023/hash/91edff07232fb1b55a505a9e9f6c0ff3-Abstract-Conference.html) (2023)
- [CRITIC: Large Language Models Can Self-Correct with Tool-Interactive Critiquing](https://proceedings.iclr.cc/paper_files/paper/2024/hash/fef126561bbf9d4467dbb8d27334b8fe-Abstract-Conference.html) (2024)
- [Breaking Mental Set to Improve Reasoning through Diverse Multi-Agent Debate](https://openreview.net/pdf/d67d70de207899a21f78262107dd3b5ec2d940b6.pdf) (2025)
- [Large Language Models Cannot Self-Correct Reasoning Yet](https://proceedings.iclr.cc/paper_files/paper/2024/hash/8b4add8b0aa8749d80a34ca5d941c355-Abstract-Conference.html) (2024)

### Model intervention

Change the training examples, optimization objective, internal representations, or generation architecture. Strategy coverage and single-answer performance can respond differently to the same intervention.

- [Reasoning Path Divergence: A New Metric and Curation Strategy to Unlock LLM Diverse Thinking](https://doi.org/10.48550/arXiv.2510.26122) (2025)
- [All Roads Lead to Rome: Incentivizing Divergent Thinking in Vision-Language Models](https://openaccess.thecvf.com/content/CVPR2026/html/Tian_All_Roads_Lead_to_Rome_Incentivizing_Divergent_Thinking_in_Vision-Language_CVPR_2026_paper.html) (2026)
- [CreativityNeuro: Steering Language Model Weights to Improve Divergent Thinking and Reduce Mode Collapse](https://proceedings.colm.cc/paper_files/paper/2026/hash/8edb116d5b288b6a9bba4c16ab647702-Abstract-Conference.html) (2026)
- [Reinforcing the Diffusion Chain of Lateral Thought with Diffusion Language Models](https://proceedings.neurips.cc/paper_files/paper/2025/hash/dffd1c523512e557f4e75e8309049213-Abstract-Conference.html) (2025)
- [Diverse Preference Optimization](https://arxiv.org/abs/2501.18101) (2025)
- [Context-Aware Intrinsic Reward for LLM Exploration](https://arxiv.org/abs/2612.16560) (2026)

[English](../README.md) · [简体中文](../README.zh-CN.md)
