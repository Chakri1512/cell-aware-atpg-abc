# Cell-Aware ATPG for NAND/NOR Standard Cells

An academic engineering project exploring **cell-aware Automatic Test Pattern Generation (ATPG)** using the open-source **ABC logic synthesis and verification tool**. The project models internal stuck-at and gate-source bridging faults for 2-input NAND and NOR standard cells using BLIF files, then uses ABC combinational equivalence checking (`cec`) to identify detecting input vectors.

## Engineering results at a glance

| Metric | Reported result |
|---|---|
| Standard cells | NAND2 and NOR2 |
| Modeled cell-internal fault cases | 12 |
| Detectable cases | 10/12 (83.3%) |
| Gate-source bridging cases detected | 8/8 |
| Stuck-at cases detected | 2/4 |

The 83.3% figure is the detection rate for this specific set of Boolean fault models, not production defect coverage. Two stuck-at models are functionally equivalent to their reference models under the chosen assumptions.

**Engineering methods:** fault-free/faulty BLIF modeling, combinational equivalence checking (CEC), counterexample-based test-vector extraction, and Bash batch execution on Linux.

[Original course report](docs/Cell-Aware-ATPG-ABC-Report.pdf) · [Hand analysis](docs/Hand-Analysis.pdf) · [Expected results](results/expected_results.md)

## Project Overview

Traditional ATPG works well at the gate level, but it can miss defects that occur **inside standard cells**. This project demonstrates a lightweight, open-source workflow for modeling cell-internal faults and deriving test patterns without relying on proprietary ATPG tools.

The work focuses on:

- 2-input NAND and NOR standard cells
- Internal stuck-at faults
- Gate-source bridging faults
- BLIF-based logic modeling
- ABC-based combinational equivalence checking
- Detecting vector extraction from counterexamples

## Key Results

### Stuck-at fault modeling

| Gate | Case | ABC result | Detecting input | Detectable? |
|---|---|---:|---:|---:|
| NAND | Best-case | Equivalent | - | No |
| NAND | Worst-case | Not equivalent | A=1, B=0 | Yes |
| NOR | Best-case | Equivalent | - | No |
| NOR | Worst-case | Not equivalent | A=1, B=0 | Yes |

### Bridging fault modeling

| Gate | Fault | ABC result | Detecting input `(A,B)` | Detectable? |
|---|---|---:|---:|---:|
| NAND | Mpa | Not equivalent | `(0,1)` | Yes |
| NAND | Mpb | Not equivalent | `(1,0)` | Yes |
| NAND | Mna | Not equivalent | `(1,1)` | Yes |
| NAND | Mnb | Not equivalent | `(1,1)` | Yes |
| NOR | Mpa | Not equivalent | `(0,0)` | Yes |
| NOR | Mpb | Not equivalent | `(0,0)` | Yes |
| NOR | Mna | Not equivalent | `(1,0)` | Yes |
| NOR | Mnb | Not equivalent | `(0,1)` | Yes |

## Repository Structure

```text
.
├── docs/
│   ├── Cell-Aware-ATPG-ABC-Report.pdf
│   ├── Hand-Analysis.pdf
│   ├── original_submission_README.txt
│   └── assets/
│       ├── abc_nand_bridging_output.png
│       └── abc_nor_bridging_output.png
├── models/
│   ├── stuck_at/
│   │   └── *.blif
│   └── bridging/
│       └── *.blif
├── results/
│   └── expected_results.md
├── scripts/
│   ├── run_bridging_cec.sh
│   └── run_stuck_at_cec.sh
├── .gitignore
├── LICENSE
└── README.md
```

## Requirements

Install ABC before running the scripts.

On Ubuntu/Debian-based systems:

```bash
sudo apt update
sudo apt install build-essential git
```

Build ABC from source:

```bash
git clone https://github.com/berkeley-abc/abc.git
cd abc
make
```

Then either add ABC to your PATH:

```bash
export PATH="$PATH:/path/to/abc"
```

or edit the scripts and replace `abc` with the full path to your ABC executable.

## How to Run

From the root of this repository:

```bash
chmod +x scripts/*.sh
./scripts/run_stuck_at_cec.sh
./scripts/run_bridging_cec.sh
```

You can also run an individual comparison manually:

```bash
abc -c "cec models/bridging/nand_spec_bridging.blif models/bridging/nand_Mpa.blif"
```

If the two BLIF networks are not equivalent, ABC reports a counterexample. That counterexample is interpreted as the detecting ATPG vector for the modeled fault.

The supplied Bash scripts batch the comparisons and display ABC output for inspection. They do not automatically calculate coverage or distinguish all execution failures from expected non-equivalence results.

## Method Summary

1. Create a fault-free BLIF model for each standard cell.
2. Create faulty BLIF models for internal stuck-at and gate-source bridging defects.
3. Run ABC `cec` between the fault-free and faulty models.
4. Interpret non-equivalence counterexamples as detecting test vectors.
5. Summarize detectable and undetectable internal faults.

## Authors

- Matthew Crump
- Chakradhar Sai Ananthagiri
- Yukai Weng

University of Utah - Electrical and Computer Engineering Department  
ECE 6745 - Testing and Verification of Digital Circuits

## Notes

This repository is organized for academic and portfolio use. The original report and hand-analysis artifact are preserved under `docs/`.
