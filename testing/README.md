# Testing (Part 2e) and Synthesis (Part 2f)

| Path | Contents |
|---|---|
| `data_hazards/` | **(e)i:** 29 programs, one per forwarding / hazard-detection case (`D01`–`D22`) plus combinations (`D23`–`D29`) |
| `control_hazards/` | **(e)ii:** 13 programs, one per control-flow instruction (`C01`–`C08`: beq, bne, blt, bge, bltu, bgeu, jal, jalr) plus combinations (`C09`–`C13`) |
| `Test_Coverage.xlsx` | Coverage spreadsheet for the report: **Data Hazards**, **Control Hazards**, **N x M Coverage**, **Single-Cycle Regression** (e)iii, **Justification** |
| `results/` | Per-program results from GHDL: trace match with RARS, instructions, cycles, CPI, and how often each forwarding / stall / flush mechanism fired |
| `Synthesis.md` | **(f):** synthesis procedure, what to report, expected critical path |
| `ghdl/` | The scripts that produced `results/`, to rerun the suite outside QuestaSim |

Every program ends with `wfi` as its last instruction, so RARS stops by dropping off the bottom, and none uses `ecall`.

Wrong-path checks work like this:
- Taken branches and jumps are followed by instructions with visible side effects: `addi s11, …`, stores, `wfi`, jumps and branches.
- Not-taken branches point at a `BAD` block that adds 100 to `s11`.
- `s11` and the stores end up in the trace, so any wrong-path instruction that isn't squashed makes the trace differ from RARS.

## Running in QuestaSim (needed for the write-up)

1. In the toolflow folder (`Project/CPRE381`), put the HW pipeline's `src/` into `proj/src/`. Leave out `Structural/`, which holds duplicate entity names.
2. Run the suites:

   ```bash
   ./3810_tf.sh test /path/to/HW_Pipelined_Processor/testing/data_hazards/*.s
   ```

   ```bash
   ./3810_tf.sh test /path/to/HW_Pipelined_Processor/testing/control_hazards/*.s
   ```

3. For each test, `output/<test>.s/` holds `compare.txt` (pass/fail, CPI) and `vsim.wlf`. Open the waveform with `vsim -view output/<test>.s/vsim.wlf`. The toolflow already logs every signal under `/tb/MyRiscv`.

Signals worth adding when annotating waveforms:

| Signal | Shows |
|---|---|
| `s_Inst_ID`, `s_Inst_EX`, `s_Inst_MEM`, `s_Inst_WB` | which instruction is in each stage |
| `s_ForwardA`, `s_ForwardB`, `s_ForwardM` | forwarding selects (10 = EX/MEM, 01 = MEM/WB) |
| `s_rd1_EX` → `s_rs1_fwd_EX`, `s_rd2_EX` → `s_rs2_fwd_EX` | stale vs. forwarded operand |
| `s_load_use`, `s_PC_stall`, `s_IF_ID_stall`, `s_ID_EX_flush` | load-use stall and bubble |
| `s_ctrl_taken`, `s_IF_ID_flush`, `s_pcsrc`, `s_PC` | taken branch/jump redirect and flush |
| `s_RegWr`, `s_RegWrAddr`, `s_RegWrData`, `s_DMemWr`, `s_DMemAddr`, `s_DMemData` | the trace the toolflow compares |

Good waveforms to annotate:
- `D06`: the double hazard, where EX/MEM wins.
- `D12`: ForwardM.
- `D16`: a load-use stall followed by ForwardA = 01.
- `D22`: no stall.
- `C13`: the wrong-path store, `wfi` and jumps being flushed.
- `D29`: everything in one loop.

## Results (GHDL, toolflow `tb.vhd` + `dump_compare.py`)

See `results/ghdl_results.md` and the spreadsheet. Summary:
- **All 42 new tests match RARS**, with both the dataflow units (`src/Hazard`) and the gate-level units (`Structural/`).
- **10 of 12 single-cycle / toolflow programs match RARS unmodified**, including the unscheduled `Proj1_mergesort.s` and `grendel.s`. The other two can't be compared, for reasons that have nothing to do with the pipeline:
  - `fibonacci.s` uses `ecall`; the SYSTEM opcode is halt in this design.
  - `Proj_sort_template.s` has an empty sort routine.
- **The original single-cycle versions of `Proj1_base_test.s` and `Proj1_cf_test.s` are not in the repo.** Only the `_sw` copies are, and those were run. To finish (e)iii, add the originals and run them the same way.
- **The jal/jalr link value is never forwarded from EX/MEM or MEM/WB** (`LINKFWD = 0` in every program). A taken jump flushes the next two instructions, so the first instruction that can read the link register sees it in the register file. The `G_FWD_MEM` link input is never used in this design.

## Rerunning with GHDL (optional)

Needs Java, GHDL (e.g. in WSL Ubuntu) and Python 3:

```powershell
.\ghdl\prepare_rars.ps1 -Jar <toolflow>\internal\Rars\RARS_CPRE3810.jar -Work C:\temp\suite -Programs data_hazards\*.s,control_hazards\*.s
```

```bash
bash ghdl/run_suite.sh ../src /mnt/c/temp/suite <toolflow>/internal/testpy > results.csv
```

`run_suite.sh` builds a simulation-only copy of the top level, which exposes the trace and hazard signals as ports. It then runs the toolflow `tb.vhd` with the memories preloaded from the RARS hex files, and compares each trace with `dump_compare.py`. The design files are not modified.
