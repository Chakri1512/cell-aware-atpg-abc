# Expected ABC Results

This file summarizes the expected combinational equivalence checking outcomes used in the project report.

## Stuck-at Faults

Run:

```bash
./scripts/run_stuck_at_cec.sh
```

Expected behavior:

| Command | Expected result | Detecting input |
|---|---|---|
| `cec nand_spec_best.blif nand_SA0_best.blif` | Equivalent | - |
| `cec nand_spec_worst.blif nand_SA0_worst.blif` | Not equivalent | A=1, B=0 |
| `cec nor_spec_best.blif nor_SA1_best.blif` | Equivalent | - |
| `cec nor_spec_worst.blif nor_SA1_worst.blif` | Not equivalent | A=1, B=0 |

## Bridging Faults

Run:

```bash
./scripts/run_bridging_cec.sh
```

Expected behavior:

| Gate | Fault model | Expected result | Detecting input `(A,B)` |
|---|---|---|---|
| NAND | `nand_Mpa.blif` | Not equivalent | `(0,1)` |
| NAND | `nand_Mpb.blif` | Not equivalent | `(1,0)` |
| NAND | `nand_Mna.blif` | Not equivalent | `(1,1)` |
| NAND | `nand_Mnb.blif` | Not equivalent | `(1,1)` |
| NOR | `nor_Mpa.blif` | Not equivalent | `(0,0)` |
| NOR | `nor_Mpb.blif` | Not equivalent | `(0,0)` |
| NOR | `nor_Mna.blif` | Not equivalent | `(1,0)` |
| NOR | `nor_Mnb.blif` | Not equivalent | `(0,1)` |
