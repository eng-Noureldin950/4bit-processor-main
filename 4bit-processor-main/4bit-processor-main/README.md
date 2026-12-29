# 4-Bit Structural Processor Core

VHDL, Intel Quartus Prime + ModelSim. Only `ieee.std_logic_1164`. Structural design only.

## Opcode table
| C3 C2 C1 C0 | Operation | Output_Bus | Select raised |
|---|---|---|---|
| 0000 | Addition | "0000" & (A+B) | sel_add |
| 0001 | Subtraction | "0000" & (A-B) | sel_sub |
| 0010 | Increment A | "0000" & (A+1) | sel_inc |
| 0011 | Decrement A | "0000" & (A-1) | sel_dec |
| 0100 | Circular shift right B | "0000" & B0 B3 B2 B1 | sel_rotr |
| 0101 | Circular shift left B | "0000" & B2 B1 B0 B3 | sel_rotl |
| 0110 | Bus merging | A & B | sel_merge |
| 0111 | Clear bus | "00000000" | none |
| 1000 | Concatenated shift left | (A & B) << 1, LSB = '0' | sel_shl |
| 1001-1111 | Unused (`when others`) | "00000000" | none |

## Compile order
full_adder, rca4, operand_cond, rot_right4, rot_left4, merge8, shl8, decoder, alu_mux, alu, processor_core

## Ownership
| Member | Block(s) | Name |
|---|---|---|
| M1 | full_adder | |
| M2 | rca4 | |
| M3 | operand_cond | |
| M4 | rot_right4, rot_left4 | |
| M5 | merge8, shl8 | |
| M6 | decoder | |
| M7 | alu_mux | |
| M8 | alu, processor_core, integration | |
| M9 | verification and report | |

Entity port lists in `src/` are frozen: they match the team plan's interface table.
Work on your own branch, open a pull request, M8 merges.
