# Synthesis (Part 2f)

Quartus is only installed on the lab machines, so the numbers below have to be filled in after running synthesis there. This page covers:
- the procedure;
- what to record;
- the critical path the design is expected to have, so the Quartus report can be checked against it.

## Procedure (same as the single-cycle project)

1. In the toolflow folder (`Project/CPRE381`), put the HW pipeline's `src/` contents into `proj/src/`.
   - Keep `RISCV_types.vhd` and the `IMem`/`DMem` instances in the top level as they are.
   - The `Structural/` folder must **not** be copied: it holds entities with the same names as `src/Hazard/`.
2. Run:

   ```bash
   ./3810_tf.sh synth
   ```

3. Open `temp/timing.txt`. It contains:
   - the worst-case setup slack against the 20 ns (50 MHz) constraint;
   - **Fmax = 1000 / (20 − slack) MHz**;
   - the full worst-case (critical) path, node by node.

If the processor gets optimized away (no timings), check that `oALUOut` is still driven by `s_aluresult`.

## Results to record

| Item | Value |
|---|---|
| Worst-case setup slack (ns) | |
| Minimum clock period = 20 − slack (ns) | |
| **Fmax (MHz)** | |
| Critical path start (register) | |
| Critical path end (register) | |
| Logic levels / data delay (ns) | |

### Critical path, component by component

Each node in `timing.txt` is named like `G_EX:G_EX|alu:G_ALU|add_sub_N:...`. List each instance/entity the path passes through, in order:

| # | Instance (top-level → leaf) | Entity | Stage |
|---|---|---|---|
| 1 | | | |
| 2 | | | |
| … | | | |

## Expected critical path

The longest combinational path should run through **EX into the fetch redirect**, because three things now share one cycle:
- forwarding;
- the 32-bit ALU;
- the next-PC selection, since redirects come from EX.

| # | Instance | Entity | Why it is on the path |
|---|---|---|---|
| 1 | `G_MEM_WB` (or `G_EX_MEM`) | `MEM_WB` / `EX_MEM` | path starts at a pipeline register output |
| 2 | `G_WB`: `GMUX1`, `GMUX2` | `mux2t1_N` | `s_RegWrData` is built from MEM/WB (MEM/WB → EX forward) |
| 2′ | `G_FWD_MEM` | `mux2t1_N` | (EX/MEM → EX forward alternative; one mux shorter) |
| 3 | `G_FWD_A` | `mux4t1_N` | forwarding mux in front of the ALU |
| 4 | `G_EX`: `G_MUX4T1_ALUA` | `mux4t1_N` | ALU A source select |
| 5 | `G_EX`: `G_ALU` → add/sub | `ALU` → `add_sub_N` → `Full_Adder_N` | 32-bit ripple-carry adder: the dominant delay |
| 6 | `G_EX`: ALU result select | `ALU` output mux | adder / logic / shift result select |
| 7 | `G_IF`: `Fetch_Ctrl_IF` `jalr_target`, `mux2` | `Fetch_IF`, `mux2t1_N` | jalr target becomes the next PC |
| 8 | `G_IF`: `PC` | `pc_reg_sf` (flush mux) → `pc_reg` | path ends at the PC register |

Close competitors to compare against the report:
- **Branch:** … `G_FWD_A`/`G_FWD_B` → `G_BRANCH_LOGIC` (`branch_logic` compare) → `s_pcsrc` → `Fetch_Ctrl_IF` (`org1` → `mux1` → `mux2`) → `PC`. It also continues through `G_HAZARD` (`s_ctrl_taken`) into the IF/ID and ID/EX flush muxes.
- **Forward select:** `G_ID_EX`/`G_EX_MEM` instruction fields → `G_FWD` (5-bit compares) → `s_ForwardA` → `G_FWD_A` select → ALU → … The select logic may arrive later than the data.
- **Memory:** `G_EX_MEM` → `DMem` read (`mem` with an asynchronous read, so it may not map to block RAM) → `G_MEM` `GLOAD` (`load_ext`) → `G_MEM_WB`. If `DMem` is implemented in logic, its 1024-entry read multiplexer can be the critical path instead. Check whether the single-cycle report showed the same.

### How the design choices affect the clock

- **Resolving branches in EX** (instead of MEM) put the next-PC muxes after the ALU in the same cycle. That trades a longer EX stage for a 2-cycle (instead of 3-cycle) taken-branch penalty.
- **Forwarding** adds one mux (`G_FWD_A`/`G_FWD_B`) plus `G_FWD_MEM` or the WB muxes in front of the ALU.
- **Shortening the path:**
  - move `G_FWD_MEM`'s selection into EX, so EX/MEM stores the forwarded value directly;
  - use a faster adder than ripple carry;
  - redirect fetch from EX/MEM instead, which costs a 3-cycle branch penalty.

## Performance (fill in Fmax)

Execution time = instructions × CPI × clock period. Instructions and cycles come from `testing/results/ghdl_results.csv`.

| Program | Instructions | Cycles | CPI | Period (ns) = 1000 / Fmax | Time (µs) |
|---|---|---|---|---|---|
| `Proj1_mergesort.s` | 1347 | 1836 | 1.363 | | |
| `grendel.s` | 2129 | 3007 | 1.412 | | |
