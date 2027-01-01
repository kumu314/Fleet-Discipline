#!/usr/bin/env bash
# Offline: mock gh responses, not repository history or credentials.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
probe="$root/skills/status-claim-staleness/scripts/staleness_probe.sh"
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
cat > "$tmp/gh" <<'MOCK'
#!/usr/bin/env bash
case "$2" in
  repos/x/r/commits/main) echo 2222222222222222222222222222222222222222;;
  repos/x/r/compare/*...2222222222222222222222222222222222222222)
    case "$SCENARIO" in
      identical) printf 'identical\t0\t0\n';;
      ahead) printf 'ahead\t3\t0\n';;
      behind) printf 'behind\t0\t1\n';;
      diverged) printf 'diverged\t2\t1\n';;
      malformed) printf 'ahead\t3\n';;
      *) exit 1;;
    esac;;
  repos/x/r/commits/*) echo 9999999999999999999999999999999999999999;;
  *) exit 1;;
esac
MOCK
chmod +x "$tmp/gh"
export PATH="$tmp:$PATH"
check() {
  local scenario=$1 recorded=$2 expected=$3 text=$4 rc=0
  SCENARIO="$scenario" bash "$probe" x/r "$recorded" >"$tmp/result" 2>&1 || rc=$?
  if [[ "$rc" != "$expected" ]] || ! grep -Fq "$text" "$tmp/result"; then
    echo "FAIL $scenario: got rc=$rc (expected $expected)" >&2
    cat "$tmp/result" >&2; return 1
  fi
  echo "PASS $scenario ($rc)"
}
check full-sha 2222222222222222222222222222222222222222 0 'main 未动'
check identical 2222222 0 'main 未动'
check ahead 1111111 1 '仍在 main 历史中: yes'
check diverged 1111111 1 '仍在 main 历史中: no'
check behind 1111111 1 '仍在 main 历史中: no'
check unavailable 1111111 2 '无法核对'
check malformed 1111111 2 '无法核对'
