#!/usr/bin/env bash
set -euo pipefail

ABC_BIN="${ABC_BIN:-abc}"
MODEL_DIR="models/stuck_at"

run_cec() {
  local spec="$1"
  local fault="$2"
  echo "============================================================"
  echo "CEC: $spec vs $fault"
  echo "============================================================"
  "$ABC_BIN" -c "cec $MODEL_DIR/$spec $MODEL_DIR/$fault" || true
  echo
}

run_cec "nand_spec_best.blif"  "nand_SA0_best.blif"
run_cec "nand_spec_worst.blif" "nand_SA0_worst.blif"
run_cec "nor_spec_best.blif"   "nor_SA1_best.blif"
run_cec "nor_spec_worst.blif"  "nor_SA1_worst.blif"
