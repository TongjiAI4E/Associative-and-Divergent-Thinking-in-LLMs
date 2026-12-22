# Benchmarks and evaluation resources

[English](../README.md) · [简体中文](../README.zh-CN.md)

The 19 entries follow the inventory in Section IV. The two I-RAVEN-X studies use different input representations. See the [evaluation protocol](figures.md#figure-6-validity-coverage-and-retention) for how to count valid alternatives before and after selection.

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

[English](../README.md) · [简体中文](../README.zh-CN.md)
