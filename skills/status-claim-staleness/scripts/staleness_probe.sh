#!/usr/bin/env bash
# staleness_probe.sh — 判断一条状态类结论是否已过期
#
# 用法: staleness_probe.sh <owner/repo> <当时核对记下的SHA>
#
# 干的事: 取当前 main head，与当时记录的基准对比，报告
#   ① main 自那时起前进了多少提交
#   ② 当时那个点是否还在 main 历史里（不在 = 被强推/rebase 过，更严重）
#
# 退出码: 0 = main 未动，结论仍有效
#         1 = main 已变动或两点分叉，结论需重核
#         2 = 用法错 / gh 未认证 / 仓库不可达
#
# 依赖: gh（已认证）。只用 GitHub API，不依赖本地 git 引用——
#       本地 origin/main 在 fetch 失败时会静默变旧，不能当现状。

set -uo pipefail

REPO="${1:-}"
RECORDED="${2:-}"

if [ -z "$REPO" ] || [ -z "$RECORDED" ]; then
  echo "用法: staleness_probe.sh <owner/repo> <当时核对的SHA>" >&2
  exit 2
fi

if ! command -v gh >/dev/null 2>&1; then
  echo "需要 gh CLI 且已认证" >&2
  exit 2
fi

if ! CURRENT=$(gh api "repos/$REPO/commits/main" --jq '.sha' 2>/dev/null) || [ -z "$CURRENT" ]; then
  echo "取不到 main head：检查仓库名是否正确、gh 是否已认证" >&2
  exit 2
fi

echo "当时核对基准 : ${RECORDED}"
echo "当前 main head: ${CURRENT}"

if [ "$RECORDED" = "$CURRENT" ]; then
  echo "结论: main 未动，基于该快照的状态类结论仍然有效。"
  exit 0
fi

# A commit can exist in the repository without being an ancestor of main.
# Compare to the head SHA we already reported (not the moving branch name).
if ! REL=$(gh api "repos/$REPO/compare/${RECORDED}...${CURRENT}" --jq '[.status, .ahead_by, .behind_by] | @tsv' 2>/dev/null); then
  echo "无法核对两点的历史关系（记录点或 API 不可用）；请重核。" >&2
  exit 2
fi
IFS=$'\t' read -r STATUS AHEAD BEHIND <<< "$REL"
if ! [[ "$AHEAD" =~ ^[0-9]+$ && "$BEHIND" =~ ^[0-9]+$ ]]; then
  echo "compare 响应不完整；无法核对历史关系。" >&2
  exit 2
fi
case "$STATUS" in
  identical)
    echo "结论: main 未动，记录的提交与当前快照相同。"
    exit 0 ;;
  ahead)
    echo "记录点仍在 main 历史中: yes"
    echo "结论: main 已前进 ${AHEAD} 个提交；基于该快照的状态类结论需重核。" ;;
  behind|diverged)
    echo "记录点仍在 main 历史中: no"
    echo "结论: 记录点不是当前 main 的祖先（${STATUS}），基于该快照的状态类结论需重核。" ;;
  *)
    echo "未知的 compare 状态；无法核对历史关系。" >&2
    exit 2 ;;
esac
exit 1
