#!/usr/bin/env bash
# Model-check every example spec shipped with the lectures.
#
#   TLA2TOOLS=/path/to/tla2tools.jar tools/check-specs.sh [lecture-dir ...]
#
# Every specs/Foo.tla that has a sibling specs/Foo.cfg is checked.
# The first line of the .cfg states what we EXPECT TLC to report:
#
#   \* EXPECT: ok          no error
#   \* EXPECT: assumption  an ASSUME is violated          (TLC exit code 10)
#   \* EXPECT: deadlock    a deadlock is found            (TLC exit code 11)
#   \* EXPECT: safety      an invariant is violated       (TLC exit code 12)
#   \* EXPECT: liveness    a temporal property is violated(TLC exit code 13)
#   \* EXPECT: assert      a PlusCal assert fails         (TLC exit code 14)
#
# Many slides deliberately show buggy specs, hence the EXPECT line.
# The specs are copied to a temporary directory first, so the PlusCal
# translation never modifies the files in the repository.
set -uo pipefail

JAR="${TLA2TOOLS:-}"
if [[ -z "$JAR" || ! -f "$JAR" ]]; then
  echo "Set TLA2TOOLS to the path of tla2tools.jar" >&2
  echo "(download: https://github.com/tlaplus/tlaplus/releases)" >&2
  exit 2
fi

root="$(cd "$(dirname "$0")/.." && pwd)"
if [[ $# -gt 0 ]]; then dirs=("$@"); else dirs=("$root"/[0-9]*/ "$root"/appendix-*/); fi

declare -A code=([ok]=0 [assumption]=10 [deadlock]=11 [safety]=12 [liveness]=13 [assert]=14)
pass=0; fail=0; failed=()

for d in "${dirs[@]}"; do
  for cfg in "$d"/specs/*.cfg; do
    [[ -e "$cfg" ]] || continue
    name="$(basename "$cfg" .cfg)"
    tla="$(dirname "$cfg")/$name.tla"
    [[ -f "$tla" ]] || { echo "MISSING $tla"; continue; }
    expect="$(head -n1 "$cfg" | sed -n 's/^\\\* EXPECT: *\([a-z]*\).*/\1/p')"
    expect="${expect:-ok}"
    tmp="$(mktemp -d)"
    cp "$(dirname "$cfg")"/*.tla "$tmp"/
    cp "$cfg" "$tmp/$name.cfg"
    (
      cd "$tmp"
      # translate the spec itself and the modules it EXTENDS (MC_*.tla)
      for m in "$name" $(sed -n 's/^EXTENDS//p' "$name.tla" | tr ',' ' '); do
        if [[ -f "$m.tla" ]] && grep -q -- '--algorithm\|--fair algorithm' "$m.tla"; then
          java -cp "$JAR" pcal.trans -nocfg "$m.tla" >> pcal.log 2>&1 || exit 99
        fi
      done
      java -XX:+UseParallelGC -cp "$JAR" tlc2.TLC -workers auto -config "$name.cfg" "$name" > tlc.log 2>&1
    )
    got=$?
    rel="${tla#$root/}"
    if [[ "$got" == "${code[$expect]:-x}" ]]; then
      echo "ok    $rel (expected $expect)"; pass=$((pass+1))
    else
      echo "FAIL  $rel (expected $expect = ${code[$expect]:-?}, TLC exit $got) -- logs in $tmp"
      fail=$((fail+1)); failed+=("$rel"); continue
    fi
    rm -rf "$tmp"
  done
done

echo; echo "$pass passed, $fail failed"
for f in "${failed[@]:-}"; do [[ -n "$f" ]] && echo "  $f"; done
[[ $fail -eq 0 ]]
