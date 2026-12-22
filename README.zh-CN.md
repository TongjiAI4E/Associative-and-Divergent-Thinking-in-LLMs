# 大语言模型中的联想思维与发散思维综述

[English](README.md) · **简体中文**

[![Papers](https://img.shields.io/badge/paper_index-182_references-blue)](assets/papers.md) [![Methods](https://img.shields.io/badge/method_families-5-purple)](assets/methods.md) [![Snapshot](https://img.shields.io/badge/literature_snapshot-2026--12--14-green)](#动态)

![](Images/divider.svg)

**在满足同样要求的前提下，怎样让大语言模型给出更多不同的选择？** 本综述关注模型如何建立联系、提出备选方案，以及筛选后还保留了哪些选择。

不用电，怎样给一间闷热的教室降温？下图两组方案各有六项，全部符合要求。**（a）** 给出了六种遮阳办法。**（b）** 还包括通风和蒸发冷却。如果学校无法安装遮阳设施，只有第二组还能提供其他选择。

![两组教室降温方案各有六项，全部有效，分别覆盖一种和三种降温机制。](Images/fig01_classroom_cooling.png)

从烟囱的抽风效应联想到在教室高低两处设置通风口，体现了**联想思维**。从“还能怎样遮阳”想到“除了遮阳，还能怎样给教室降温”，就是**发散思维**的一个例子。

## 动态

**2026 年 12 月 22 日** · 更新正文配图、研究对比和[编号文献索引](assets/papers.md)。本篇叙述性综述选取了截至 **2026 年 12 月 14 日** 可获得的研究。

[182 篇文献](assets/papers.md) · [17 项方法对比](assets/methods.md) · [19 项评测资源](assets/benchmarks.md) · [8 幅正文配图](assets/figures.md)

## 目录

| 章节 | 可直接查阅的内容 |
| --- | --- |
| [综述配套资源](#综述配套资源) | [正文图集](assets/figures.md) · [引文数据](assets/papers.json) · [文献检索与统计](#文献检索与统计) |
| [任务类型](#任务类型) | 语义联想、类比迁移、概念组合、开放构思、多路径问题求解 |
| [方法与论文](#方法与论文) | [提示引导](#提示引导) · [知识检索](#知识检索) · [候选方案探索](#候选方案探索) · [反馈修订](#反馈修订) · [模型干预](#模型干预) |
| [评测基准](#评测基准) | [基准索引](assets/benchmarks.md) · [评估与发现](#评估与发现) |
| [对比分析](#同一研究内的对比) | [回答趋同](#回答趋同) · [有效性、覆盖与保留](#有效性覆盖与保留) · [研究内对比](#同一研究内的对比) |
| [应用场景](#应用场景) | 科研辅助、创意内容生成、交互规划与人机共创 |
| [开放问题](#开放问题) | [补充文献](#补充文献) · [引用方式](#引用方式) |

## 综述配套资源

综述围绕三个问题展开。

1. **RQ1** · 对当前任务而言，有效答案之间的哪些差异有意义？
2. **RQ2** · 在相同约束下，如何生成并保留更多不同的有效方案？
3. **RQ3** · 在相同质量门槛和可比资源预算下，如何衡量多样性的提升？

![综述第二至第七节依次介绍任务、方法、评测、对比分析、应用和开放问题。](Images/fig03_survey_taxonomy.png)

[正文图 1–8](assets/figures.md) · [下载 BibTeX](assets/references.bib) · [查看 JSON](assets/papers.json) · [年度统计](assets/year-counts.csv)

[文献索引](assets/papers.md)沿用正文参考文献编号。JSON 记录列出每篇文献的编号、BibTeX 引用键和引用它的章节，部分记录还保留了本地文献库的分类标签。

### 文献检索与统计

[检索词表](assets/keywords.csv)涵盖五类任务，可用于扩充文献库。在仓库根目录打开 PowerShell 7，运行以下命令。

~~~powershell
# 按出版年份统计正文引用的文献数。
./scripts/year-counts.ps1

# 每组检索词最多获取 10 条 Crossref 候选记录，去重后保存。
./scripts/collect-papers.ps1 -PerQuery 10 | Set-Content -Encoding utf8 candidates.json

# 检查 Markdown 中指向本地文件的链接。
./scripts/check-links.ps1
~~~

将候选记录加入书目之前，请核对其与任务的相关性。年度统计反映本综述引用的文献数量。

## 任务类型

| 任务 | 什么算一个候选答案？ | 如何判断候选答案有效且彼此不同？ |
| --- | --- | --- |
| 语义联想 | 对提示词的回应，或一组词 | 提示词与回应之间的联系要符合题意。词组的语义离散程度衡量的是另一种性质。 |
| 类比迁移 | 从源情境到目标情境的映射及其应用 | 在新目标上应用映射时，仍能保持相关角色或变换关系。 |
| 概念组合 | 对概念组合的解释，或融合源概念的作品 | 各元素要形成连贯的整体，能否产出相应作品还需单独检验。 |
| 开放构思 | 回应任务要求的一项提案 | 提案可以在问题界定、机制或主题上有差异。相关性与可行性取决于任务要求。 |
| 多路径问题求解 | 一种策略或一条完整轨迹 | 每条路径都要到达目标，再按等价规则判断两条有效路径是否应分别计数。 |

## 方法与论文

当有效回答反复出现时，可以换用不同的知识来源，或按策略分支搜索。当回答违反约束时，可以借助反馈修订。若候选池中已有多种有效解，先在同一候选池上比较筛选方法。

[查看 17 项研究的干预环节、成本与比较条件](assets/methods.md)

以下五类方法按干预环节划分。一个系统可以采用多种方法。例如，SciMON 先检索科学文献，再据此修订构想。所列研究既包括直接评价候选方案的实验，也包括研究搜索、修订等探索机制的工作。

### 提示引导

通过重新界定问题、引出类比或分解任务，改变构思的起点。在设计任务中，最先看到的示例本身也可能造成思维固着。

| 论文 | 年份 |
| --- | ---: |
| [IDEAFix: Evaluation Framework for Creative Defixation Prompting in LLMs](https://doi.org/10.48550/arXiv.2606.00875) | 2026 |
| [Enhancing Creativity in Large Language Models through Associative Thinking Strategies](https://doi.org/10.48550/arXiv.2405.06715) | 2024 |
| [Large Language Models as Analogical Reasoners](https://proceedings.iclr.cc/paper_files/paper/2024/hash/4990dad2c1696224de42573d0222554a-Abstract-Conference.html) | 2024 |
| [Self-Discover: Large Language Models Self-Compose Reasoning Structures](https://arxiv.org/abs/2402.03620) | 2024 |

### 知识检索

引入模型可以借鉴的来源、关系或既往尝试，以形成不同的方案。对于科研构思，还需检查检索到的工作如何支持提案所建立的联系。

| 论文 | 年份 |
| --- | ---: |
| [SciMon: Scientific Inspiration Machines Optimized for Novelty](https://aclanthology.org/2024.acl-long.18/) | 2024 |
| [NOVA: An Iterative Planning Framework for Enhancing Scientific Innovation with Large Language Models](https://aclanthology.org/2025.findings-acl.1099/) | 2025 |
| [MIR: Methodology Inspiration Retrieval for Scientific Research Problems](https://aclanthology.org/2025.acl-long.1390/) | 2025 |
| [ResearchAgent: Iterative Research Idea Generation over Scientific Literature with Large Language Models](https://aclanthology.org/2025.naacl-long.342/) | 2025 |

### 候选方案探索

模型可以直接采样完整方案，也可以从中间状态分支搜索。搜索发现备选路径，剪枝和最终选择决定哪些路径得以保留。

| 论文 | 年份 |
| --- | ---: |
| [Verbalized Sampling: How to Mitigate Mode Collapse and Unlock LLM Diversity](https://proceedings.mlr.press/v306/zhang26hy.html) | 2026 |
| [Tree of Thoughts: Deliberate Problem Solving with Large Language Models](https://proceedings.neurips.cc/paper_files/paper/2023/hash/271db9922b8d1f4dd7aaef84ed5ac703-Abstract-Conference.html) | 2023 |
| [Graph of Thoughts: Solving Elaborate Problems with Large Language Models](https://arxiv.org/abs/2308.09687) | 2023 |
| [Answer Probing-Guided Search for Diverse Solution Exploration of LLMs](https://arxiv.org/abs/2608.30345) | 2026 |
| [Beyond One Path: Evaluating and Enhancing Divergent Thinking in Interactive LLM Agents](https://arxiv.org/abs/2605.28465) | 2026 |
| [Turning Up the Heat: Min-p Sampling for Creative and Coherent LLM Outputs](https://proceedings.iclr.cc/paper_files/paper/2025/hash/afa5f124e36bed5cc2125067005d43f5-Abstract-Conference.html) | 2025 |
| [Quality Diversity through Human Feedback: Towards Open-Ended Diversity-Driven Optimization](https://proceedings.mlr.press/v235/ding24h.html) | 2024 |

### 反馈修订

利用批评意见、工具结果或其他智能体的草稿修改候选答案。评价修改后的答案可衡量修订效果，记录被舍弃的方案则能追踪探索过程。

| 论文 | 年份 |
| --- | ---: |
| [Self-Refine: Iterative Refinement with Self-Feedback](https://proceedings.neurips.cc/paper_files/paper/2023/hash/91edff07232fb1b55a505a9e9f6c0ff3-Abstract-Conference.html) | 2023 |
| [CRITIC: Large Language Models Can Self-Correct with Tool-Interactive Critiquing](https://proceedings.iclr.cc/paper_files/paper/2024/hash/fef126561bbf9d4467dbb8d27334b8fe-Abstract-Conference.html) | 2024 |
| [Breaking Mental Set to Improve Reasoning through Diverse Multi-Agent Debate](https://openreview.net/pdf/d67d70de207899a21f78262107dd3b5ec2d940b6.pdf) | 2025 |
| [Large Language Models Cannot Self-Correct Reasoning Yet](https://proceedings.iclr.cc/paper_files/paper/2024/hash/8b4add8b0aa8749d80a34ca5d941c355-Abstract-Conference.html) | 2024 |

### 模型干预

通过改变训练样本、优化目标、内部表示或生成架构来影响输出。同一项干预对策略覆盖度和单个答案表现的影响可能不同。

| 论文 | 年份 |
| --- | ---: |
| [Reasoning Path Divergence: A New Metric and Curation Strategy to Unlock LLM Diverse Thinking](https://doi.org/10.48550/arXiv.2510.26122) | 2025 |
| [All Roads Lead to Rome: Incentivizing Divergent Thinking in Vision-Language Models](https://openaccess.thecvf.com/content/CVPR2026/html/Tian_All_Roads_Lead_to_Rome_Incentivizing_Divergent_Thinking_in_Vision-Language_CVPR_2026_paper.html) | 2026 |
| [CreativityNeuro: Steering Language Model Weights to Improve Divergent Thinking and Reduce Mode Collapse](https://proceedings.colm.cc/paper_files/paper/2026/hash/8edb116d5b288b6a9bba4c16ab647702-Abstract-Conference.html) | 2026 |
| [Reinforcing the Diffusion Chain of Lateral Thought with Diffusion Language Models](https://proceedings.neurips.cc/paper_files/paper/2025/hash/dffd1c523512e557f4e75e8309049213-Abstract-Conference.html) | 2025 |
| [Diverse Preference Optimization](https://arxiv.org/abs/2501.18101) | 2025 |
| [Context-Aware Intrinsic Reward for LLM Exploration](https://arxiv.org/abs/2612.16560) | 2026 |

## 评测基准

下表对应正文第四节的 19 项评测资源。两项 I-RAVEN-X 研究分别使用符号输入和文本输入。

| 资源 | 任务 | 评测对象 | 解读时需注意 |
| --- | --- | --- | --- |
| [LWOW](https://www.nature.com/articles/s41597-025-05156-9) | 联想 | 联想词频率 | 反映词汇联想常模 |
| [CDAT](https://aclanthology.org/2026.findings-eacl.138/) | 联想 | 语境中的新颖性 | 需同时判断是否符合语境 |
| [DAT](https://doi.org/10.1073/pnas.2022340118) | 联想 | 词集的语义离散度 | 未要求建立具体联系 |
| [DRAT](https://doi.org/10.48550/arXiv.2605.13450) | 联想 | 筛选后的联想 | 未验证是否符合全部锚词 |
| [VASR](https://ojs.aaai.org/index.php/AAAI/article/view/25096) | 视觉类比 | 图像选择 | 从给定选项中选择 |
| [KiVA](https://proceedings.iclr.cc/paper_files/paper/2025/file/435cce71b4007699041dfffa4f034079-Paper-Conference.pdf) | 类比 | 分阶段准确率 | 迁移需单独计分 |
| [CARV](https://proceedings.colm.cc/paper_files/paper/2026/hash/557a20663907ed637c2807f608d5bec2-Abstract-Conference.html) | 类比 | 目标图像描述准确率 | 未排除编码器误差 |
| [I-RAVEN-X （符号）](https://proceedings.mlr.press/v284/camposampiero25a.html) | 类比鲁棒性 | 规则扰动下的表现 | 多项条件同时变化 |
| [I-RAVEN-X （文本）](https://doi.org/10.1177/29498732261419316) | 类比泛化 | 属性与答案得分 | 已提供真实属性 |
| [CreativeMashup](https://escholarship.org/uc/item/4fj0m0cw) | 概念组合 | 分阶段解释能力 | 生成能力另行评估 |
| [Vibe Blending](https://openaccess.thecvf.com/content/CVPR2026/papers/Yang_Vibe_Spaces_for_Creatively_Connecting_and_Expressing_Visual_Concepts_CVPR_2026_paper.pdf) | 视觉组合 | 对融合结果的偏好 | 不同概念对的共有属性不同 |
| [NoveltyBench](https://proceedings.colm.cc/paper_files/paper/2025/hash/a6a066fb44f2fe0d36cf740c873b8890-Abstract-Conference.html) | 开放生成 | 不同且有用的回答数 | 结果随提示变化 |
| [Infinity-Chat](https://proceedings.neurips.cc/paper_files/paper/2025/hash/754d5a526a5ee5a47220664a0eb92751-Abstract-Datasets_and_Benchmarks_Track.html) | 开放生成 | 模型内及跨模型相似性 | 模型供应商构成影响重合度 |
| [GuessBench](https://arxiv.org/abs/2506.00814) | 创意理解 | 概念猜测准确率 | 只测理解 |
| [LiveIdeaBench](https://www.nature.com/articles/s41467-026-70245-1) | 构思 | 按关键词分组的评审打分 | 可行性由模型评定 |
| [IDEAFix](https://doi.org/10.48550/arXiv.2606.00875) | 构思 | 流畅性、多样性与新颖性 | 流畅性采用研究自定义指标 |
| [CreativityPrism](https://openreview.net/forum?id=3pfsQcEtNC) | 跨领域 | 质量、新颖性与多样性 | 排名随任务变化 |
| [MUTATE](https://arxiv.org/abs/2605.28465) | 多路径求解 | 走通的预定义路径 | 动作变化不足以证明策略不同 |
| [ALPS](https://arxiv.org/abs/2608.15979) | 形式化构造 | 形式有效性 | 找到一个有效解即可 |

## 评估与发现

### 回答趋同

十个回答可能只表达了少数几种想法。[Tang 等人](https://arxiv.org/abs/2612.03587)在四个模型和三个测试集上发现，**每组直接采样十个回答，有效回答平均只形成 1.01–2.81 个语义簇**。另一项实验将温度设为 2.0，每个任务采样 100 次，最大的三个簇平均占全部回答的 66.5%。当温度超过 2.0 时，回答之间的语义距离继续增大，有效率却急剧下降。

![图 2 展示有效回答的聚类数量、累计占比、温度对多样性与有效性的影响，以及不同模型规模下的效用。](Images/fig02_convergence.png)

### 有效性、覆盖与保留

| 阶段 | 记录什么 | 图 6 示例 |
| --- | --- | --- |
| 逐条检查 | 记录所有尝试，包括重复和失败的回答，始终使用同一验收规则。 | 八次尝试中有七个回答有效。 |
| 统计有效类别 | **K<sub>B</sub>** 表示预算 B 下有效回答覆盖的类别数。仅在已知全部有效类别时，才能除以类别总数计算覆盖率。 | 七个有效回答共覆盖三类。 |
| 检查筛选结果 | **R<sub>keep</sub>** 表示筛选后保留的类别占原有有效类别的比例。比较筛选方法时，固定候选池和保留名额。 | 保留 s₁ 和 s₂ 可留下 2/3 的类别，保留 s₁ 和 s₄ 只能留下 1/3。 |

![图 6 展示八次尝试的有效性检查、类别统计、筛选结果及搜索过程记录。](Images/fig06_evaluation_protocol.png)

如果没有有效回答，保留类别数为零，保留比例无定义。报告平均比例时，应注明排除了多少个输入。若改写引入了新类别，应将其计为一次新的生成。

**怎样分类取决于用户要做的决定。** 图 1（a）的六项方案都靠遮阳降温。若考虑安装方式，前两项向外伸出建筑立面，后四项覆盖窗洞。只保留外遮阳篷和窗顶雨篷，降温机制全部保留，安装方式却只保留了两类中的一类。

### 同一研究内的对比

- **科研构思。** 在 [LiveIdeaBench](https://www.nature.com/articles/s41467-026-70245-1) 上，Claude-3.7-Sonnet 开启思考模式后，原创性评分从 7.81 升至 8.06，模型评定的可行性从 5.46 升至 5.70。衡量同一关键词下构想差异的流畅性得分从 7.80 降至 7.48。
- **入选提案。** [AlphaIdeaBench](https://arxiv.org/abs/2610.33644) 对 100 个任务的入选提案按 1–5 分打分。SciMON 的方法新颖性得分最高（3.95），场景新颖性仅为 1.47。该实验使用同一底座模型生成和评审提案，评分可能受模型偏好影响。
- **算术求解。** 在 [24 点](https://arxiv.org/abs/2608.30345)任务中，Qwen3-8B 每题输出 16 个答案。与温度为 1 的重复采样相比，APTS 将覆盖率从 61.79% 提高到 69.13%，平均正确率从 95.59% 降至 94.45%。基线温度改为 1.5 后，APTS 的两项指标都更高。
- **资源成本。** 固定每题输出 16 个答案时，APTS 每题多用 3.97 秒。固定词元预算后，重复采样能生成 29 个答案，APTS 的覆盖率优势由 7.34 个百分点缩至 1.32 个百分点，耗时反而少了 1.29 秒。原研究未报告这 29 个答案的平均正确率。
- **交互规划。** 在 [MUTATE](https://arxiv.org/abs/2605.28465) 的 56 条预定义路径中，基于 Claude Sonnet 4.6 的基础智能体、EscapeAgent 和 ReDNA 分别走通了 30、37 和 41 条，平均步数分别为 26.9、43.9 和 32.8。
- **最终筛选。** [Tree of Thoughts](https://proceedings.neurips.cc/paper_files/paper/2023/hash/271db9922b8d1f4dd7aaef84ed5ac703-Abstract-Conference.html) 在 20 道填字题中搜到了 7 道题的正确解，默认筛选器最终只交付了 4 道题的正确解。这组数字统计的是解出的题数，无法据此推断策略数。

[图 7 展示原量表上的对比](assets/figures.md#figure-7-within-study-comparisons) · [图 8 追踪失败与恢复过程](assets/figures.md#figure-8-failure-and-recovery)

## 应用场景

| 场景 | 实际问题 | 延伸阅读 |
| --- | --- | --- |
| 科研辅助 | 信号减弱可能源于仪器漂移或样本变化。这两种假设分别需要怎样的验证实验？ | [专家盲评](https://proceedings.iclr.cc/paper_files/paper/2025/hash/ea94957d81b1c1caf87ef5319fa6b467-Abstract-Conference.html) · [SciMON](https://aclanthology.org/2024.acl-long.18/) |
| 创意内容生成 | 一个概念组合从构想到最终图像，是否仍保留了原有的结合方式？ | [CreativeMashup](https://escholarship.org/uc/item/4fj0m0cw) · [CreBench](https://ojs.aaai.org/index.php/AAAI/article/view/39962) |
| 问题求解与交互规划 | 移除首选方案依赖的资源后，智能体能否通过另一条路径达成目标？ | [MUTATE 与 ReDNA](https://arxiv.org/abs/2605.28465) |
| 交互式共创 | 参考元素重组次数增加后，草图是否更多样？谁提出、修改并选定了最终方案？ | [CreativeConnect](https://doi.org/10.1145/3613904.3642794) · [设计固着研究](https://doi.org/10.1145/3613904.3642919) |

另一个问题是不同作者的作品是否趋同。[议论文写作实验](https://proceedings.iclr.cc/paper_files/paper/2024/hash/02dec8877fb7c6aa9a79f81661baca7c-Abstract-Conference.html)发现，在 InstructGPT 辅助下，文章之间的多样性低于独立写作，差异主要集中在模型贡献的文本中。

## 开放问题

- **固定质量门槛。** 改变验收门槛后，哪些方法依然能够提供更多有效选择？
- **对齐与趋同。** 当模型辅助写作提高单篇作品的质量时，会不会也让不同作者的作品更加相似？
- **协作中的归因与约束。** 如何记录人和模型各自的贡献，并追踪谁提出或改变了约束？
- **辨别不同策略。** 两个有效解法的措辞或中间步骤可能不同，如何判断它们是否真正依赖不同的机制？
- **修复还是切换。** 哪些失败信号值得沿原路径再试一次？哪些信号提示应探索新策略？
- **跨任务与跨模态迁移。** 在一种情境下识别出某种关系，能否帮助模型在另一种情境中正确应用它？
- **多样性的决策价值。** 在固定预算下，什么情况下多生成一类候选方案能改善最终选择？

## 补充文献

欢迎通过 Pull Request 补充论文或更正条目。请附上论文原始链接，指出对应的任务或方法，并用一句话说明实验评估了什么。

## 引用方式

本综述的公开引用信息发布后，将在此补充书目详情与 BibTeX 条目。
