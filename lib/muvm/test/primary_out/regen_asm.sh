#!/bin/bash
# Regenerate the emitted-asm review corpus: every .ir case under test/
# (cases/, cases_*/, top-level) at O0-O3 for both the Linux (asm/) and
# Win64 (asm_win/) primary backends. Basename-keyed like the suite.
# Usage: ./regen_asm.sh [muvm_tool]   (default ../muvm_tool)
set -u
cd "$(dirname "$0")/.." || exit 1
T="${1:-./muvm_tool}"
mkdir -p primary_out/asm primary_out/asm_win
n=0; skip=0
for ir in $(find cases cases_loopver cases_predcom cases_sink -name '*.ir' | sort) \
          $(ls *.ir 2>/dev/null | sort); do
  b=$(basename "$ir" .ir)
  for o in O0 O1 O2 O3; do
    if ! "$T" "$ir" x $o --module --emit-asm --arch x86_64 --os linux \
         --backend primary > "primary_out/asm/$b.$o.s" 2>/dev/null; then
      rm -f "primary_out/asm/$b.$o.s"; skip=$((skip+1)); continue
    fi
    if [ ! -s "primary_out/asm/$b.$o.s" ]; then
      rm -f "primary_out/asm/$b.$o.s"; skip=$((skip+1)); continue
    fi
    "$T" "$ir" x $o --module --emit-asm --arch x86_64 --os windows \
      --backend primary > "primary_out/asm_win/$b.$o.win.s" 2>/dev/null \
      || rm -f "primary_out/asm_win/$b.$o.win.s"
    n=$((n+1))
  done
done
echo "regen done: $n files, $skip skipped"
