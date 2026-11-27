<div align="center">
  <img src="docs/assets/logo.svg" width="140" alt="Fleet-Discipline logo">

  <h1>Fleet-Discipline（中文说明）</h1>

  <p><strong>从真实多 agent 生产中淬炼的 agent 纪律与验证技能包。</strong><br>
  <em>每条规则都能追溯到一个真实发生过的事故。</em></p>

  <p>
    <a href="./LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="license"></a>
    <img src="https://img.shields.io/badge/skills-10-8ab4f8.svg" alt="10 skills">
    <img src="https://img.shields.io/badge/dependencies-zero-success.svg" alt="zero dependencies">
    <img src="https://img.shields.io/badge/format-SKILL.md-lightgrey.svg" alt="SKILL.md convention">
  </p>

  <p>
    <a href="#收录了什么">收录了什么</a> ·
    <a href="#用法">用法</a> ·
    <a href="#设计原则">设计原则</a> ·
    <a href="#家族">家族</a> ·
    <a href="./README.md">English</a>
  </p>
</div>

## 为什么

只跑一个 agent → 你 review 它的每一步，review 是有效的。**一支 agent 舰队并行 → review 成了瓶颈**，而且失败模式反复就是那几种：

- agent **嘴上**说 done——退出码 0，事情没做
- 结论不带快照就出口（"在 main 上"——几点的 main？）
- 永远不会红的判据（自证闸门）
- 看着在跑的演示
- 没有分母的百分比

本包里的每颗技能都是其中一种失败的**实战解药**——事故之后写成，因为真拦住过才留下。实测读数与判定原样保留；这里没有愿望，只有打过的仗。

## 收录了什么

| 技能 | 它给你什么 |
|---|---|
| [silent-failure-triage](skills/silent-failure-triage/SKILL.md) | 假成功判定手册（退出码 0 但事情没做成）：管道对 `$?` 撒谎、空输出的四种成因、从未触发过的检查。宣布完成、合入、清理之前先读它。 |
| [decision-hygiene](skills/decision-hygiene/SKILL.md) | 给选项、下推荐、报状况时的输出纪律：前提先行、断言可证伪、不可逆动作先落实回滚、14 条机械硬规则。 |
| [verify-before-trust](skills/verify-before-trust/SKILL.md) | 动手前读规则原文；上游未决标记（TODO/❌）冻结全部下游。 |
| [criterion-self-evidence-check](skills/criterion-self-evidence-check/SKILL.md) | 抓住自证性判据（永远不红的门）；两条探针+三种修法，另附让只读审计真正触发的技法。 |
| [two-axis-review](skills/two-axis-review/SKILL.md) | 双轴评审 diff——Standards 轴与 Spec 轴各跑全新子代理，发现必须带引文。（改编自 [mattpocock/skills](https://github.com/mattpocock/skills)，MIT。） |
| [status-claim-staleness](skills/status-claim-staleness/SKILL.md) | 状态类结论必须带快照标识、交付前重核（"X 在 main 上""PR #N 还是草稿"都算）；附时效探针脚本。 |
| [cite-verification-before-delivery](skills/cite-verification-before-delivery/SKILL.md) | 交付前引文对账：打印被引行、双向否证缺席断言、裸行号改写为稳定锚。 |
| [evidence-discipline](skills/evidence-discipline/SKILL.md) | 写作可信度：把每个抽象判断退回可观察证据（动作、数字、场景），让读者自己下结论。 |
| [demo-honesty-audit](skills/demo-honesty-audit/SKILL.md) | 演示或渲染物料出门前，核查每个"看着在跑"的功能是否真在跑；样例数据永远不许冒充实况。 |
| [diagnosing-bugs](skills/diagnosing-bugs/SKILL.md) | 反馈环先行的调试法：先建一个对*这个* bug 会红的秒级可重复信号，再谈假设。（改编自 [mattpocock/skills](https://github.com/mattpocock/skills)，MIT。） |

## 用法

把任意 `skills/<name>/` 目录复制进你的 agent 技能目录：

| 宿主 | 路径 |
|---|---|
| Claude Code | `~/.claude/skills/` |
| 任何遵循 `SKILL.md` 约定的宿主 | 其技能目录 |

注意：

- 每颗技能自足：10 颗里 9 颗是单个 `SKILL.md`；`status-claim-staleness` 额外附带一颗正文实际引用的探针脚本（`scripts/staleness_probe.sh`，需 `gh` 已登录）。
- **脱敏声明**——真实机器路径、内部项目与工具名、个人标识符已在发布前移除；实测读数与判定原样保留。没有任何技能依赖本机基础设施。
- 技能正文为中文（它们实战验证时用的语言）；技能名与目录结构遵循上表的英文约定。

## 设计原则

1. **验证优先。** 断言必须做在比命令自身输出低一层的位置：把状态读回来、比对哈希、数行数。信任是裁决，不是默认。
2. **证据而非态度。** 主张要带分母、出处、可证伪判据；"看着对"永远不是判定。
3. **Fail closed。** 无法验证的主张按"未验证"上报；无法证明会触发的守卫按"不存在"处理。

## 本包审计自己

这个包用自家的规矩管自家的事：技能入选必须有真实事故背书（不是假想情形）、提案先过自家 decision-hygiene 的硬规则、落地前全量过脱敏扫描。见 [CONTRIBUTING.md](./CONTRIBUTING.md)。

## 家族

| 仓库 | 层 |
|---|---|
| **[ProofDeck](https://github.com/kumu314/proofdeck)** | 运行时验收闸——每张任务必须*证明* done，fail-closed，哈希链留证 |
| **[Agent-Evals](https://github.com/kumu314/Agent-Evals)** | 离线回归证据——能力用确定性方法打分，零 API |
| **Fleet-Discipline**（本包） | agent 自己随身携带的纪律 |
| **[deid-publish-kit](https://github.com/kumu314/deid-publish-kit)** | 发布闸——让真实事故叙事能走出大门的那道关 |

四者出自同一支个人多 agent 舰队，从四层讲同一个验证故事：运行时的闸、离线的回归、agent 脑子里的纪律、门口的脱敏关。

## 状态与路线图

`v0.1.0` —— 第一批：上述 10 颗，已在日常生产中使用数月。第二批的开放方向：

- `advice_lint` —— decision-hygiene 14 条硬规则背后的机械体检器；修掉一个已知误报（N/N 形状的编号枚举）后随批二发布
- 批二技能：agent-exec-discipline、done-ledger、stale-output-layers、grilling、writing-for-agents、python-silent-data-errors、acceptance-probe-fixture-integrity

## 参与与许可

[CONTRIBUTING.md](./CONTRIBUTING.md) —— 头号规则只有一条：**技能需要事故背书，不是观点背书。** MIT —— 见 [LICENSE](./LICENSE)；改编作品在 [ATTRIBUTION.md](./ATTRIBUTION.md) 署名。
