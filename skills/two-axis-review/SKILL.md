---
name: two-axis-review
description: |
  评审 diff/分支/PR：Standards 轴读仓库标准文档（CODING_STANDARDS/CONTRIBUTING）+ Fowler 气味基线兜底，Spec 轴读 issue/spec 报缺失/做偏/夹带；两轴各跑全新子代理、发现带引用、聚合禁合并禁重排。不适用：同会话自审、找 null/竞态（用内置 review）、没有 commit、想看全库架构漂移。触发词：评审、审一下这个分支、能不能合、是否按 spec 做、scope creep。
---
# two-axis-review — 两轴评审

## R — 原文

> "Present the two reports under `## Standards` and `## Spec` headings, verbatim or lightly cleaned. Do **not** merge or rerank findings, because the two axes are deliberately separate (see *Why two axes*)."
>
> "A change can pass one axis and fail the other: Code that follows every standard but implements the wrong thing → **Standards pass, Spec fail.** Code that does exactly what the issue asked but breaks the project's conventions → **Spec pass, Standards fail.**"

出处：`skills/engineering/code-review/SKILL.md`（"Aggregate" · "Why two axes"）。（自译：把两份报告分别放在 `## Standards` 与 `## Spec` 两个标题下，原文呈现或轻度清理。**不要**合并、也不要重排发现，因为两轴是被刻意分开的。一次改动可以通过一轴而失败另一轴：完全遵守每一条标准却实现了错的东西 → 标准过、规格挂；精确做了 issue 要求的事却破坏了项目约定 → 规格过、标准挂。）

## I — 自述

两轴不是"两个检查项"，而是**两个互不覆盖的失效面**。

- **Standards**：这段代码是不是按本仓库写代码的方式写的？读仓库自己的文档（`CODING_STANDARDS.md`、`CONTRIBUTING.md` 必须在列），再用一套 Fowler 12 条气味基线兜底。
- **Spec**：这段代码是不是在做原始 issue / spec 要的那件事？读 spec，报"缺了、做偏了、做了没要求的东西"。

为什么必须分开：合规的错误实现，和合 spec 的破窗代码，是两种不同的病。合成一个结论，通过的轴会替失败的轴洗白。所以聚合阶段**禁合并、禁重排、禁选跨轴总冠军**，只给每轴一句"最差的那条"。

两条配套律：仓库文档压过气味基线，气味永远写成 "possible Feature Envy" 这种判断句，不是硬违规；工具（lint / type / CI）已经强制的一律跳过，不重复检查。

执行形态是**两个全新上下文的子代理并行跑**，互不看对方推理，主会话照原样拼两块。发现必须带引用——标准文件加规则、气味加被引的 hunk、或 spec 的某一行。引用是唯一让结论可核的东西，因为子代理产出的是假设，不是证据。

它还有一条隐含的收敛纪律：判断题那一半每次跑结果都会不同，所以一次 pass 是**线索清单**，不是待清零的缺陷表。

## A1 — 实际案例

**它永远不会跑干净**（c19，CURATED-REPORT，读者原话进官方文档）

- 问题：一位读者描述了这个循环——"`/code-review` 和 `/improve-code-architecture` 每次跑都能找到新东西。我改完再跑，一遍又一遍。"
- 归因：每次修复都往待审代码里加新代码；Judgement call 那半每次给出不同结果。技能里没有任何收敛保证。
- 结论：一次 pass 当线索清单；只处理背后有引用规则的项，然后停。
- 结果：这条停止纪律被写进官方文档，成为该技能的显式边界。

**同上下文自审**（c20，CURATED-REPORT，读者原话被收进官方文档）

- 问题：在写代码的那个会话里直接评审。
- 原话："Same context reviewing itself isn't review, it's confirmation bias with a slash command."
- 结论：审的人手里有塑造了这段代码的每一个假设，独立评审者不会有这些假设。
- 结果：这条成为"从干净会话自己调 `/code-review`"的推荐依据，也解释了为什么 `implement` 内置的评审步骤受批评；#1341 把 fresh-context 规则推广到全部派子代理的技能。

**五票四小时**（c21，CURATED-REPORT，含真实耗时数字）

- 问题：`code-review` 在"终点之外"的位置跑，尚未建出来的票被当成失败，于是触发新一轮修复与复审。
- 结果：一个五票的功能，"review 与 fix 的循环吃掉大约四小时"。
- 结论：全流程只在终点跑一次评审；看到第二次宽评审启动，就让它只做针对已修项的聚焦检查然后停。

## A2 — 触发条件

**情境**
1. 手上有一个 diff（分支、PR、WIP），要同时回答"做对了吗"和"做的是对的东西吗"。
2. 用户说"审一下这个分支"、"review since X"、"看下这个 PR 能不能合"。
3. spec 已存在，怀疑实现漏了需求、或夹带了没要求的东西。
4. `implement` / `implement-spec` 收尾，需要终点评审。
5. 一份评审报告只有一堆问题，没人回答"这符合原 issue 吗"。

**语言信号（中英）**
`评审 / 审一下 / 看下这个 PR / 分支能不能合 / 是不是按 spec 做的 / 有没有夹带 / 合规吗 / 跟需求对得上吗 / 从 X 之后改了什么` · `review this branch / review since X / PR review / does it match the spec / two-axis review / standards vs spec / scope creep / is this built right vs the right thing`

**与相邻能力区分（初稿，阶段 3 回填）**
- vs **内置 code_review 工具**：那个是 lint / 格式级静态检查；本卡是方法论级双轴判断，且明确跳过工具已强制的项。
- vs **diagnosing-bugs**：那边查"为什么坏了"；本卡查"这是不是要的东西"。
- vs **deep-module-design**：本卡不判形状好不好，形状问题只作为气味或线索出现。
- vs **improve-codebase-architecture**：那边看全库漂移，本卡只看一个 diff。
- vs **pr-shape**：那边写 PR 正文，本卡产评审结论。

## E — 执行步骤

1. **钉固定点**。完成标准：`git rev-parse <fp>` 通过，且 `git diff <fp>...HEAD` 非空。任一条失败就停在这里——错误的 ref 与空 diff 必须在派子代理之前炸掉。
2. **找 spec 源**（按序：commit 里的 `#123` / `Closes #45`；用户给的路径；`docs/` `specs/` `.scratch/` 下与分支同名的文件；最后问用户）。完成标准：拿到 spec 正文，或明确记录"没有 spec"。
3. **找 standards 源**并附基线。完成标准：仓库标准文件清单已列（含 `CODING_STANDARDS.md` / `CONTRIBUTING.md`，若存在），12 条气味基线全文已备好——子代理没有别的入口读它。
4. **同一消息里并行发两个子代理**（前台）。完成标准：两份 brief 都含 diff 命令、commit 列表、各自材料、≤400 词要求，且各自声明全新上下文。
5. **聚合**。完成标准：`## Standards` 与 `## Spec` 两块分列；无合并、无跨轴排序；结尾只有"每轴发现数 + 每轴最差一条"。
6. **交付为线索**。完成标准：每条发现带引用；只处理有引用规则支撑的项；写明"到此为止"，不追清零。

判停点：步骤 1 失败即停；没有 spec → Spec 轴跳过并在报告里写明，禁止从代码反推需求；子代理开始递归调 `/code-review` → 立刻中断（有超过 50 个 agent 的实录）。

## B — 边界

**不要用**
- 在写代码的同一会话里自审（c20）——那是"带斜杠命令的确认偏误"。
- 想找 null 路径、竞态、off-by-one → 用内置 review，本卡不做 bug 狩猎。
- 没有 commit（三点 diff 看不见暂存区与工作区）→ 先 commit，再评审。
- 想看全库架构漂移 → `improve-codebase-architecture`。
- 想让它"跑到干净" → 不存在这个状态，见 c19。

**失败模式（实证）**
- **合并两轴 / 跨轴选冠军**（ce14、p30）：弱轴被强轴洗白。
- **把气味报成硬违规**（ce14、p31）：仓库文档压过基线，气味永远是 "possible X"。
- **只查一轴**（ce39）：合规的错误实现，或合 spec 的破窗代码，直接漏网。
- **追清零死循环**（c19）：判断题那半永远有新结果。
- **同上下文评审**（c20）：审的人共享了作者的假设。
- **评审跑错时机**（c21）：五票四小时，且未建票被误判为失败。
- **子代理递归再调本技能**（docs 实录，>50 agents）：brief 没禁委派；社区修法是加一行 "do not invoke /code-review or spawn additional agents"，仍未进正式技能。
- **重复检查工具已强制的东西**（p32）：把 lint 能定的问题写进评审，挤掉判断题的注意力。

**盲点**
- 作者明说子代理输出是假设、会引错位置或夸大影响，技能却不复核——引用只保证"可核"，不保证"已核"。
- 与 harness 内置 `/code-review` 同名冲突是"最常被报告且未修"的问题；插件市场安装与普通安装下谁遮蔽谁不同，能力边界随安装方式漂移。
- 12 条气味基线来自 Fowler 单本书的单章，被当作 minimum baseline；但除了"repo overrides"这一句，没有维护机制说清"哪些气味在本仓库该被长期压制"。
- 没有 spec 时 Spec 轴直接跳过，于是不写 spec 的团队会长期只跑单轴，而报告读起来仍像双轴评审——缺失被静默成"无发现"。
