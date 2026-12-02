#!/bin/bash
# usage: run_suite.sh <src dir> <work dir from prepare_rars.ps1> <toolflow internal/testpy dir>
D="$(cd "$(dirname "$0")" && pwd)"
SRC="$(cd "$1" && pwd)"
PROGS="$(cd "$2" && pwd)"
TESTPY="$(cd "$3" && pwd)"
W="$PROGS/_build"; rm -rf "$W"; mkdir -p "$W"

python3 "$D/make_sim.py" "$SRC/RISCV_Processor.vhd" "$W/sim_top.vhd" "$TESTPY/tb.vhd" "$W/tb_sim.vhd" >/dev/null || exit 1

ghdl -a --std=08 -frelaxed --workdir="$W" "$SRC/RISCV_types.vhd"
find "$SRC" -name "*.vhd" ! -name RISCV_types.vhd ! -name mem.vhd ! -name RISCV_Processor.vhd > "$W/files.txt"
echo "$W/sim_top.vhd" >> "$W/files.txt"
while IFS= read -r f; do ghdl -a --std=08 -frelaxed --workdir="$W" "$f" 2>"$W/err.txt" || { echo "ANALYZE FAIL: $f"; grep -v warning "$W/err.txt" | head -5; }; done < "$W/files.txt"
ghdl -a --std=08 -frelaxed --workdir="$W" "$D/sim_mem.vhd" || exit 1
ghdl -a --std=08 -frelaxed --workdir="$W" "$W/tb_sim.vhd" || exit 1
ghdl -e --std=08 -frelaxed --workdir="$W" tb > "$W/elab.log" 2>&1 || { echo "ELABORATION FAILED"; grep -v -i warning "$W/elab.log" | head; exit 1; }

echo "name,result,instructions,cycles,cpi,FA_EXMEM,FA_MEMWB,FB_EXMEM,FB_MEMWB,FM,LOADUSE,CTRL,LINKFWD"
for P in "$PROGS"/*/; do
  name=$(basename "$P")
  [ "$name" = "_build" ] && continue
  cd "$P"
  rm -f dump.txt coverage.txt
  timeout 600 ghdl -r --std=08 -frelaxed --workdir="$W" tb --stop-time=50ms > ghdl.log 2>&1
  cat rars_err.txt rars.txt > rars_full.txt 2>/dev/null
  python3 "$TESTPY/dump_compare.py" dump.txt rars_full.txt > compare.txt 2>&1
  if grep -q "Oh no" compare.txt || ! grep -q "Execution is stopping" dump.txt; then res=FAIL; else res=PASS; fi
  ins=$(grep -oE "Instructions: *[0-9]+" compare.txt | grep -oE "[0-9]+$")
  cyc=$(grep -oE "Cycles: *[0-9]+" compare.txt | grep -oE "[0-9]+$")
  cpi=$(grep -oE "CPI: *[0-9.]+" compare.txt | grep -oE "[0-9.]+$")
  cov=$(sed -E 's/[A-Z_]+=//g; s/ /,/g' coverage.txt 2>/dev/null)
  echo "$name,$res,$ins,$cyc,$cpi,${cov:-,,,,,,,}"
done
