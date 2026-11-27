# Fleet-Discipline（中文说明）

一套 agent 纪律与验证技能包，从数月真实多 agent 生产使用中淬炼而成——每条规则都能追溯到一个真实发生过的事故：假成功、过期结论、永远不响的判据、看着在跑的演示。

它是技能包，不是框架：每个目录都是独立的 `SKILL.md`，可以一颗一颗单独采用；没有运行时、没有配置、技能之间没有依赖。

## 收录清单

| 技能 | 一句话价值 |
|---|---|
| [silent-failure-triage](skills/silent-failure-triage/SKILL.md) | 假成功判定手册（退出码 0 但事情没做成）：管道让 `$?` 说谎、空输出四种成因、从不触发的守卫。宣布完成/合并/清理前先读。 |
| [decision-hygiene](skills/decision-hygiene/SKILL.md) | 选项、推荐、状况陈述的输出纪律：先提前提再结论、断言可证伪、不可逆动作先落实回滚，14 条机械硬规则。 |
| [verify-before-trust](skills/verify-before-trust/SKILL.md) | 动手前先读权威原文并做口径对账；上游有未决标记（TODO/❌）就冻结下游。 |
| [criterion-self-evidence-check](skills/criterion-self-evidence-check/SKILL.md) | 抓出"自己证明自己"的判据（永远不红的大门）；两条探针、三类修法，含让只读审计真变红的手法。 |
| [two-axis-review](skills/two-axis-review/SKILL.md) | 两轴评审 diff——Standards 与 Spec 刻意分开，各跑全新上下文子代理，发现必须带引用。（改编自 [mattpocock/skills](https://github.com/mattpocock/skills)，MIT） |
| [status-claim-staleness](skills/status-claim-staleness/SKILL.md) | 每条随共享状态变化的结论（"main 上有 X""PR #N 还是 DRAFT"）必须绑定快照标识并在交付前重核；附过期探针脚本。 |
| [cite-verification-before-delivery](skills/cite-verification-before-delivery/SKILL.md) | 交付前引文对账：被引行原样打印、缺席断言双向否证、裸行号改写成稳定锚。 |
| [evidence-discipline](skills/evidence-discipline/SKILL.md) | 写作可信度：把每个抽象判断退回可观察证据（动作、数字、场景），让读者自己得结论。 |
| [demo-honesty-audit](skills/demo-honesty-audit/SKILL.md) | 演示/答辩/宣传片前核查每个"看起来在跑"的功能是否真在跑；样例数据不许冒充实时。 |
| [diagnosing-bugs](skills/diagnosing-bugs/SKILL.md) | 反馈环先行的调试纪律：先建秒级、可重复、能对本 bug 变红的信号，再谈假设。（改编自 [mattpocock/skills](https://github.com/mattpocock/skills)，MIT） |

## 用法

把任意 `skills/<name>/` 目录复制进你的 agent 技能目录——Claude Code（`~/.claude/skills/`）、zcode（`~/.zcode/skills/`），或任何遵循 `SKILL.md` 约定的环境。每个目录自包含：10 颗里 9 颗只有单个 `SKILL.md`；`status-claim-staleness` 额外附带一个正文引用的探针脚本（`scripts/staleness_probe.sh`，需 `gh` 已认证）。

包内示例已做泛化处理：真实机器路径、内部项目与工具名、个人标识均已去除；实测读数与判定结论保持原样未改。

## 设计原则

1. **验证优先。** 断言的层级必须比"命令自己的输出"更低一层：读回状态、比对哈希、数命中条数。信任是判定出来的，不是默认的。
2. **证据而非态度。** 主张必须带分母、出处与可证伪判据；"看着没问题"永远不构成判定。
3. **fail-closed。** 无法验证的结论按"未验证"报告；无法证明会响的守卫，按"守卫不存在"对待。

## 许可与出处

MIT——见 [LICENSE](LICENSE)。

`two-axis-review` 与 `diagnosing-bugs` 改编自 [mattpocock/skills](https://github.com/mattpocock/skills)（MIT）；其余出处见 [ATTRIBUTION.md](ATTRIBUTION.md)。
