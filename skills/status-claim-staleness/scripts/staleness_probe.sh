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
#         1 = main 已前进，结论需重核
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

CURRENT=$(gh api "repos/$REPO/commits/main" --jq '.sha' 2>/dev/null)
if [ -z "$CURRENT" ]; then
  echo "取不到 main head：检查仓库名是否正确、gh 是否已认证" >&2
  exit 2
fi

echo "当时核对基准 : ${RECORDED}"
echo "当前 main head: ${CURRENT}"

if [ "$RECORDED" = "$CURRENT" ]; then
  echo "结论: main 未动，基于该快照的状态类结论仍然有效。"
  exit 0
fi

# 记录点是否仍可达？不可达 = 被强推/rebase，那比"前进了几步"严重得多
if gh api "repos/$REPO/commits/$RECORDED" --jq '.sha' >/dev/null 2>&1; then
  REACHABLE=yes
else
  REACHABLE=no
fi

AHEAD=$(gh api "repos/$REPO/compare/${RECORDED}...main" --jq '.ahead_by' 2>/dev/null)
# 记录点不存在/不可比时 compare 回的是错误 JSON，.ahead_by 取不到 → 原样吐出会很难看
case "$AHEAD" in
  ''|*[!0-9]*) AHEAD="取不到（记录点可能不在 main 历史，或 compare 接口不可用）" ;;
  *) AHEAD="${AHEAD} 个提交" ;;
esac

echo "main 自那时起前进: ${AHEAD}"
echo "记录点仍在 main 历史中: ${REACHABLE}"

if [ "$REACHABLE" = "no" ]; then
  echo "结论: 记录点已不在 main 历史（可能被强推/rebase）——基于它的任何结论都必须重核。"
else
  echo "结论: main 已前进 ${AHEAD}——基于该快照的状态类结论需重核后才能当现状用。"
fi
exit 1
