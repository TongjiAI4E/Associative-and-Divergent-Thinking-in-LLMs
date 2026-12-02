# 大语言模型的联想思维与发散思维综述

[English](README.md) · **简体中文**

[![Papers](https://img.shields.io/badge/paper_index-37_resources-blue)](assets/papers.md) [![Methods](https://img.shields.io/badge/method_families-5-purple)](assets/methods.md) [![Snapshot](https://img.shields.io/badge/literature_snapshot-2026--11--01-green)](#动态)

![](Images/divider.svg)

本仓库配套一篇关于语言模型与多模态模型联想和发散思维的综述。文献围绕三个问题组织：模型面对什么任务？方法如何改变模型可以探索的方案？实验实际测量了什么？

模型能找到多少种真正不同的解法？假设要为教室想出六种不用电的降温方案。六种遮阳设计都可能有效，却只覆盖一种机制。遮阳、通风和蒸发冷却则覆盖三种机制。电风扇看似又添一种思路，却违反了不用电的要求。

## 动态

**作者** 待补充 · **综述全文 / 预印本** 链接待公布  
**文献快照** 2026 年 11 月 1 日

[论文索引](assets/papers.md) · [方法索引](assets/methods.md) · [评测基准索引](assets/benchmarks.md)

[任务类型](#任务类型) · [方法与论文](#方法与论文) · [评测基准](#评测基准) · [评估与发现](#评估与发现) · [应用场景](#应用场景) · [开放问题](#开放问题) · [引用方式](#引用方式)

## 综述配套资源

![任务、方法、应用与实验证据之间的关系](Images/fig03_1201.png)

[浏览正文七幅图](assets/figures.md) · [下载参考文献 BibTeX](assets/references.bib) · [查看结构化引文数据](assets/papers.json) · [查看年度统计](assets/year-counts.csv)

参考文献按正文首次引用的顺序排列，共有 163 个不同的引用键。JSON 记录列出每篇文献被哪些章节引用，并保留来源中的书目信息。其中 61 条记录的题名经规范化处理后，与本地论文目录唯一匹配，因此还附有文献库编号、证据角色和类别。精选阅读索引共收录 37 个链接。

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
| 概念组合 | 对概念组合的解释，或融合源概念的作品 | 各元素要形成连贯的整体；能否产出相应作品还需单独检验。 |
| 开放构思 | 回应任务要求的一项提案 | 提案可以在问题界定、机制或主题上有差异。相关性与可行性取决于任务要求。 |
| 多路径问题求解 | 一种策略或一条完整轨迹 | 每条路径都要到达目标，再按等价规则判断两条有效路径是否应分别计数。 |

## 方法与论文

以下五类方法按干预发生的位置划分，一个系统可以采用多种方法。例如，SciMON 先检索科学文献，再据此修订构想。所列研究既包括直接评价候选方案的实验，也包括研究搜索、修订等探索机制的工作。

### 提示引导

通过重新界定问题、引出类比或分解任务，改变构思的起点。在设计任务中，最先看到的示例本身也可能造成思维固着。

- [IDEAFix: Evaluation Framework for Creative Defixation Prompting in LLMs](https://doi.org/10.48550/arXiv.2606.00875) (2026)
- [Enhancing Creativity in Large Language Models through Associative Thinking Strategies](https://doi.org/10.48550/arXiv.2405.06715) (2024)
- [Large Language Models as Analogical Reasoners](https://proceedings.iclr.cc/paper_files/paper/2024/hash/4990dad2c1696224de42573d0222554a-Abstract-Conference.html) (2024)
- [Self-Discover: Large Language Models Self-Compose Reasoning Structures](https://arxiv.org/abs/2402.03620) (2024)

### 知识检索

引入模型可以借鉴的来源、关系或既往尝试，以形成不同的方案。对于科研构思，还需检查检索到的工作如何支持提案所建立的联系。

- [SciMon: Scientific Inspiration Machines Optimized for Novelty](https://aclanthology.org/2024.acl-long.18/) (2024)
- [NOVA: An Iterative Planning Framework for Enhancing Scientific Innovation with Large Language Models](https://aclanthology.org/2025.findings-acl.1099/) (2025)
- [MIR: Methodology Inspiration Retrieval for Scientific Research Problems](https://aclanthology.org/2025.acl-long.1390/) (2025)
- [ResearchAgent: Iterative Research Idea Generation over Scientific Literature with Large Language Models](https://aclanthology.org/2025.naacl-long.342/) (2025)

### 候选方案探索

模型可以直接采样完整方案，也可以从中间状态分支搜索。搜索发现备选路径，剪枝和最终选择决定哪些路径得以保留。

- [Verbalized Sampling: How to Mitigate Mode Collapse and Unlock LLM Diversity](https://proceedings.mlr.press/v306/zhang26hy.html) (2026)
- [Tree of Thoughts: Deliberate Problem Solving with Large Language Models](https://proceedings.neurips.cc/paper_files/paper/2023/hash/271db9922b8d1f4dd7aaef84ed5ac703-Abstract-Conference.html) (2023)
- [Graph of Thoughts: Solving Elaborate Problems with Large Language Models](https://arxiv.org/abs/2308.09687) (2023)
- [Answer Probing-Guided Search for Diverse Solution Exploration of LLMs](https://arxiv.org/abs/2608.30345) (2026)
- [Beyond One Path: Evaluating and Enhancing Divergent Thinking in Interactive LLM Agents](https://arxiv.org/abs/2605.28465) (2026)

### 反馈修订

利用批评意见、工具结果或其他智能体的草稿修改候选答案。评价修改后的答案可衡量修订效果，记录被舍弃的方案则能追踪探索过程。

- [Self-Refine: Iterative Refinement with Self-Feedback](https://proceedings.neurips.cc/paper_files/paper/2023/hash/91edff07232fb1b55a505a9e9f6c0ff3-Abstract-Conference.html) (2023)
- [CRITIC: Large Language Models Can Self-Correct with Tool-Interactive Critiquing](https://proceedings.iclr.cc/paper_files/paper/2024/hash/fef126561bbf9d4467dbb8d27334b8fe-Abstract-Conference.html) (2024)
- [Breaking Mental Set to Improve Reasoning through Diverse Multi-Agent Debate](https://openreview.net/pdf/d67d70de207899a21f78262107dd3b5ec2d940b6.pdf) (2025)
- [Large Language Models Cannot Self-Correct Reasoning Yet](https://proceedings.iclr.cc/paper_files/paper/2024/hash/8b4add8b0aa8749d80a34ca5d941c355-Abstract-Conference.html) (2024)

### 模型干预

通过改变训练样本、优化目标、内部表示或生成架构来影响输出。同一项干预对策略覆盖度和单个答案表现的影响可能不同。

- [Reasoning Path Divergence: A New Metric and Curation Strategy to Unlock LLM Diverse Thinking](https://doi.org/10.48550/arXiv.2510.26122) (2025)
- [All Roads Lead to Rome: Incentivizing Divergent Thinking in Vision-Language Models](https://openaccess.thecvf.com/content/CVPR2026/html/Tian_All_Roads_Lead_to_Rome_Incentivizing_Divergent_Thinking_in_Vision-Language_CVPR_2026_paper.html) (2026)
- [CreativityNeuro: Steering Language Model Weights to Improve Divergent Thinking and Reduce Mode Collapse](https://proceedings.colm.cc/paper_files/paper/2026/hash/8edb116d5b288b6a9bba4c16ab647702-Abstract-Conference.html) (2026)
- [Reinforcing the Diffusion Chain of Lateral Thought with Diffusion Language Models](https://proceedings.neurips.cc/paper_files/paper/2025/hash/dffd1c523512e557f4e75e8309049213-Abstract-Conference.html) (2025)

## 评测基准

选择资源时，先确定要观察的对象。最后一列说明解读各项得分时需要考虑的边界。

| 资源与论文 | 任务 | 评分对象 | 解读要点 |
| --- | --- | --- | --- |
| [LWOW](https://www.nature.com/articles/s41597-025-05156-9) | 联想 | 联想反应频率 | 提供词汇联想常模 |
| [DAT](https://doi.org/10.1073/pnas.2022340118) | 联想 | 词组内各词的语义距离 | 任务未要求建立词间联系 |
| [DRAT](https://doi.org/10.48550/arXiv.2605.13450) | 联想 | 经筛选的联想反应 | 是否同时契合所有锚点仍待验证 |
| [KiVA](https://proceedings.iclr.cc/paper_files/paper/2025/file/435cce71b4007699041dfffa4f034079-Paper-Conference.pdf) | 类比 | 分阶段正确率 | 迁移表现单独评分 |
| [CARV](https://proceedings.colm.cc/paper_files/paper/2026/hash/557a20663907ed637c2807f608d5bec2-Abstract-Conference.html) | 类比 | 目标描述的正确率 | 编码器误差的影响尚未厘清 |
| [I-RAVEN-X, Camposampiero et al.](https://proceedings.mlr.press/v284/camposampiero25a.html) | 类比鲁棒性 | 规则扰动下的表现 | 输入为符号 |
| [I-RAVEN-X, Hersche et al.](https://doi.org/10.1177/29498732261419316) | 类比泛化 | 属性得分与答案得分 | 输入为文本 |
| [CreativeMashup](https://escholarship.org/uc/item/4fj0m0cw) | 概念组合 | 分阶段解释能力 | 生成能力单独评估 |
| [GuessBench](https://arxiv.org/abs/2506.00814) | 创意理解 | 概念猜测正确率 | 仅评估理解能力 |
| [LiveIdeaBench](https://www.nature.com/articles/s41467-026-70245-1) | 构思 | 评审组对各关键词下构想的评分 | 实际可行性未经检验 |
| [IDEAFix](https://doi.org/10.48550/arXiv.2606.00875) | 构思 | 流畅性、多样性、新颖性 | 流畅性的定义取决于该研究 |
| [CreativityPrism](https://openreview.net/forum?id=3pfsQcEtNC) | 跨领域 | 质量、新颖性、多样性 | 排名取决于具体任务 |
| [MUTATE](https://arxiv.org/abs/2605.28465) | 多路径求解 | 成功完成的已编目路径 | 仅改变动作不足以计作新路径 |
| [ALPS](https://arxiv.org/abs/2608.15979) | 边界诊断：形式构造 | 形式有效性检查 | 给出一个有效解即可 |

## 评估与发现

| 观察单位 | 要回答的问题 | 应记录什么 |
| --- | --- | --- |
| 单个候选答案 | 这个构想或解法是否满足任务要求？ | 接受标准、相关性、可行性或正确性，以及判断新颖性时使用的参照语料。 |
| 候选答案集合 | 模型产生了多少种有效且彼此不同的思路？ | 采样数、无效和重复输出、等价规则、有效类别数。 |
| 探索与选择过程 | 有潜力的备选方案在哪里出现，又在哪里被舍弃？ | 探索过的分支、剪枝与选择决策、失败尝试、恢复步骤，以及生成和验证成本。 |

**以下三组研究内对比说明，指标的选择会影响对结果的解读。**

- **解法覆盖度。** 在 24 点任务中，Qwen3-8B 每题生成 16 个输出。与重复采样相比，APTS 将 Cov@16 从 0.6179 提高到 0.6913，而 Acc@16 从 0.9559 降至 0.9445。即使输出数量相同，消耗的词元数和验证成本仍可能不同。 [论文](https://arxiv.org/abs/2608.30345)
- **构想质量。** 在 LiveIdeaBench 上，Claude-3.7-Sonnet 开启思考模式后，原创性评分从 7.81 升至 8.06，可行性评分从 5.46 升至 5.70，流畅性评分从 7.80 降至 7.48。这里的可行性来自评审组的判断。 [论文](https://www.nature.com/articles/s41467-026-70245-1)
- **交互路径。** 在 MUTATE 的 56 条已编目路径中，基于 Claude Sonnet 4.6 的 ReDNA 找到 41 条，基础智能体找到 30 条。平均步数从 26.9 增至 32.8，动作原创性得分从 2.764 降至 2.616。 [论文](https://arxiv.org/abs/2605.28465)

本综述按实验标注证据角色。**直接证据**衡量联想、映射、组合、构想或策略。**机制证据**展示搜索或修订等操作。**边界诊断**检验识别能力或形式有效性等前提条件。同一篇论文可以提供多种证据，例如 CreativeMashup 分别评估了识别视觉组合和生成组合的能力。 [论文](https://escholarship.org/uc/item/4fj0m0cw)

## 应用场景

| 场景 | 实际问题 | 延伸阅读 |
| --- | --- | --- |
| 科研辅助 | 哪些假设既有文献支持，又能导出可检验的预测？ | [专家盲评](https://proceedings.iclr.cc/paper_files/paper/2025/hash/ea94957d81b1c1caf87ef5319fa6b467-Abstract-Conference.html) · [SciMON](https://aclanthology.org/2024.acl-long.18/) |
| 创意内容生成 | 一个概念组合从构想到最终图像，是否仍保留了原有的结合方式？ | [CreativeMashup](https://escholarship.org/uc/item/4fj0m0cw) · [CreBench](https://ojs.aaai.org/index.php/AAAI/article/view/39962) |
| 问题求解与交互规划 | 首个策略失败后，智能体能否走通一条替代路径？ | [MUTATE 与 ReDNA](https://arxiv.org/abs/2605.28465) |
| 交互式共创 | 参考示例能帮助设计师探索新概念，还是会让草图受制于第一个示例？ | [CreativeConnect](https://doi.org/10.1145/3613904.3642794) · [设计固着研究](https://doi.org/10.1145/3613904.3642919) |

## 开放问题

- **辨别不同策略。** 两个有效解法的措辞或中间步骤可能不同，如何判断它们是否真正依赖不同的机制？
- **修复还是切换。** 哪些失败信号值得沿原路径再试一次？哪些信号提示应探索新策略？
- **跨任务与跨模态迁移。** 在一种情境下识别出某种关系，能否帮助模型在另一种情境中正确应用它？
- **多样性的决策价值。** 在固定预算下，什么情况下多生成一类候选方案能改善最终选择？

## 引用方式

本综述的公开引用信息发布后，将在此补充书目详情与 BibTeX 条目。
