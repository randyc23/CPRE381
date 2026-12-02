# GHDL results

Each program ran on the HW pipeline (toolflow `tb.vhd`) and its register/memory write trace was compared with RARS (`dump_compare.py`).
"Structural" is the same run with the gate-level units from `Structural/` swapped into `src/Hazard/`.

Event columns count clock cycles in which each mechanism was active:
FA/FB = ForwardA/ForwardB select (10 = EX/MEM, 01 = MEM/WB), FM = ForwardM, LU = load-use stall,
CTRL = taken branch/jump flush, LINK = an EX/MEM forward of a jal/jalr link value.

## Data hazard tests (e)i

| Program | Dataflow | Structural | Instr | Cycles | CPI | FA 10 | FA 01 | FB 10 | FB 01 | FM | LU | CTRL | LINK |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `D01_fwd_exmem_rs1` | PASS | PASS | 28 | 32 | 1.143 | 11 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `D02_fwd_exmem_rs2` | PASS | PASS | 28 | 32 | 1.143 | 2 | 0 | 9 | 0 | 0 | 0 | 0 | 0 |
| `D03_fwd_memwb_rs1` | PASS | PASS | 28 | 32 | 1.143 | 2 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| `D04_fwd_memwb_rs2` | PASS | PASS | 28 | 32 | 1.143 | 2 | 0 | 0 | 5 | 0 | 0 | 0 | 0 |
| `D05_regfile_distance3` | PASS | PASS | 27 | 31 | 1.148 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `D06_fwd_double_hazard` | PASS | PASS | 29 | 33 | 1.138 | 8 | 0 | 6 | 0 | 0 | 0 | 0 | 0 |
| `D07_fwd_x0_never` | PASS | PASS | 26 | 30 | 1.154 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `D08_fwd_lui_auipc` | PASS | PASS | 28 | 32 | 1.143 | 4 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| `D09_fwd_load_memwb` | PASS | PASS | 30 | 34 | 1.133 | 2 | 2 | 0 | 2 | 0 | 0 | 0 | 0 |
| `D10_fwd_mem_address` | PASS | PASS | 25 | 29 | 1.16 | 4 | 2 | 1 | 0 | 1 | 0 | 0 | 0 |
| `D11_fwd_store_data` | PASS | PASS | 26 | 30 | 1.154 | 2 | 0 | 3 | 1 | 3 | 0 | 0 | 0 |
| `D12_fwdM_load_to_store` | PASS | PASS | 31 | 35 | 1.129 | 2 | 0 | 0 | 1 | 5 | 0 | 0 | 0 |
| `D13_fwd_branch_operands` | PASS | PASS | 26 | 38 | 1.462 | 4 | 1 | 1 | 2 | 0 | 0 | 4 | 0 |
| `D14_fwd_jalr_target` | PASS | PASS | 24 | 34 | 1.417 | 7 | 1 | 0 | 0 | 0 | 0 | 3 | 0 |
| `D15_link_value` | PASS | PASS | 22 | 30 | 1.364 | 4 | 0 | 0 | 0 | 0 | 0 | 2 | 0 |
| `D16_stall_loaduse_rtype` | PASS | PASS | 29 | 38 | 1.31 | 2 | 3 | 0 | 3 | 0 | 5 | 0 | 0 |
| `D17_stall_loaduse_itype` | PASS | PASS | 35 | 46 | 1.314 | 2 | 7 | 0 | 0 | 0 | 7 | 0 | 0 |
| `D18_stall_loaduse_address` | PASS | PASS | 28 | 36 | 1.286 | 3 | 4 | 0 | 0 | 0 | 4 | 0 | 0 |
| `D19_stall_loaduse_branch` | PASS | PASS | 25 | 45 | 1.8 | 2 | 5 | 0 | 1 | 0 | 6 | 5 | 0 |
| `D20_stall_loaduse_jalr` | PASS | PASS | 21 | 31 | 1.476 | 3 | 2 | 0 | 0 | 0 | 2 | 2 | 0 |
| `D21_stall_byte_half_loads` | PASS | PASS | 36 | 46 | 1.278 | 3 | 4 | 0 | 2 | 0 | 6 | 0 | 0 |
| `D22_no_stall_cases` | PASS | PASS | 33 | 39 | 1.182 | 2 | 0 | 0 | 0 | 1 | 0 | 1 | 0 |
| `D23_combo_stall_then_forward` | PASS | PASS | 25 | 31 | 1.24 | 6 | 1 | 0 | 3 | 0 | 2 | 0 | 0 |
| `D24_combo_two_sources` | PASS | PASS | 25 | 29 | 1.16 | 3 | 3 | 3 | 1 | 1 | 0 | 0 | 0 |
| `D25_combo_pointer_chase` | PASS | PASS | 27 | 41 | 1.519 | 3 | 4 | 0 | 3 | 0 | 6 | 2 | 0 |
| `D26_combo_alu_load_store` | PASS | PASS | 25 | 29 | 1.16 | 2 | 3 | 0 | 0 | 3 | 0 | 0 | 0 |
| `D27_combo_double_with_load` | PASS | PASS | 26 | 32 | 1.231 | 3 | 2 | 1 | 1 | 0 | 2 | 0 | 0 |
| `D28_combo_memory_ordering` | PASS | PASS | 29 | 35 | 1.207 | 2 | 2 | 0 | 1 | 1 | 2 | 0 | 0 |
| `D29_combo_dense_loop` | PASS | PASS | 64 | 84 | 1.312 | 20 | 0 | 6 | 12 | 1 | 6 | 5 | 0 |

## Control hazard tests (e)ii

| Program | Dataflow | Structural | Instr | Cycles | CPI | FA 10 | FA 01 | FB 10 | FB 01 | FM | LU | CTRL | LINK |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `C01_beq` | PASS | PASS | 35 | 51 | 1.457 | 7 | 0 | 0 | 0 | 0 | 0 | 6 | 0 |
| `C02_bne` | PASS | PASS | 30 | 44 | 1.467 | 4 | 0 | 0 | 0 | 0 | 0 | 5 | 0 |
| `C03_blt` | PASS | PASS | 32 | 48 | 1.5 | 4 | 0 | 0 | 0 | 0 | 0 | 6 | 0 |
| `C04_bge` | PASS | PASS | 30 | 46 | 1.533 | 1 | 0 | 3 | 0 | 0 | 0 | 6 | 0 |
| `C05_bltu` | PASS | PASS | 32 | 48 | 1.5 | 4 | 0 | 0 | 0 | 0 | 0 | 6 | 0 |
| `C06_bgeu` | PASS | PASS | 30 | 44 | 1.467 | 1 | 0 | 3 | 0 | 0 | 0 | 5 | 0 |
| `C07_jal` | PASS | PASS | 24 | 38 | 1.583 | 1 | 0 | 0 | 0 | 0 | 0 | 5 | 0 |
| `C08_jalr` | PASS | PASS | 41 | 65 | 1.585 | 10 | 0 | 1 | 0 | 0 | 0 | 10 | 0 |
| `C09_combo_back_to_back` | PASS | PASS | 25 | 45 | 1.8 | 1 | 0 | 0 | 0 | 0 | 0 | 8 | 0 |
| `C10_combo_recursion` | PASS | PASS | 512 | 838 | 1.637 | 34 | 81 | 41 | 30 | 0 | 50 | 136 | 0 |
| `C11_combo_branch_data` | PASS | PASS | 34 | 52 | 1.529 | 9 | 2 | 0 | 0 | 0 | 2 | 6 | 0 |
| `C12_combo_loops` | PASS | PASS | 99 | 145 | 1.465 | 31 | 4 | 3 | 1 | 0 | 0 | 21 | 0 |
| `C13_combo_wrong_path_effects` | PASS | PASS | 21 | 35 | 1.667 | 4 | 0 | 0 | 0 | 1 | 0 | 5 | 0 |

## Single-cycle / toolflow programs (e)iii

| Program | Dataflow | Structural | Instr | Cycles | CPI | FA 10 | FA 01 | FB 10 | FB 01 | FM | LU | CTRL | LINK |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `Proj1_base_test_sw` | PASS | PASS | 54 | 58 | 1.074 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `Proj1_cf_test_sw` | PASS | PASS | 180 | 240 | 1.333 | 1 | 0 | 0 | 0 | 0 | 0 | 28 | 0 |
| `Proj1_mergesort` | PASS | PASS | 1347 | 1836 | 1.363 | 213 | 93 | 225 | 48 | 11 | 11 | 237 | 0 |
| `Proj2_mergesort_sw` | PASS | PASS | 1195 | 1517 | 1.269 | 1 | 0 | 0 | 11 | 0 | 0 | 159 | 0 |
| `Proj_sort_template` | FAIL | FAIL | 7 | 1028 | 146.9 |  |  |  |  |  |  |  |  |
| `addiseq` | PASS | PASS | 11 | 15 | 1.364 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `demo1` | PASS | PASS | 19 | 23 | 1.211 | 5 | 1 | 1 | 1 | 0 | 0 | 0 | 0 |
| `fibonacci` | FAIL | FAIL | 139 | 193 | 1.388 | 22 | 0 | 18 | 18 | 18 | 17 | 17 | 0 |
| `grendel` | PASS | PASS | 2129 | 3007 | 1.412 | 431 | 340 | 176 | 184 | 152 | 358 | 258 | 0 |
| `grendel_sw` | PASS | PASS | 2781 | 3125 | 1.124 | 0 | 0 | 0 | 4 | 0 | 0 | 170 | 0 |
| `lab3Seq` | PASS | PASS | 22 | 26 | 1.182 | 8 | 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| `simplebranch` | PASS | PASS | 12 | 26 | 2.167 | 0 | 0 | 2 | 0 | 0 | 0 | 5 | 0 |

`fibonacci` (uses `ecall`) and `Proj_sort_template` (empty sort routine) cannot be compared with RARS on this processor; see the Single-Cycle Regression sheet.
