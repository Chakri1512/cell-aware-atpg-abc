#!/usr/bin/env bash
set -euo pipefail

ABC_BIN="${ABC_BIN:-abc}"
MODEL_DIR="models/bridging"

run_cec() {
  local spec="$1"
  local fault="$2"
  echo "============================================================"
  echo "CEC: $spec vs $fault"
  echo "============================================================"
  "$ABC_BIN" -c "cec $MODEL_DIR/$spec $MODEL_DIR/$fault" || true
  echo
}

run_cec "nand_spec_bridging.blif" "nand_Mpa.blif"
run_cec "nand_spec_bridging.blif" "nand_Mpb.blif"
run_cec "nand_spec_bridging.blif" "nand_Mna.blif"
run_cec "nand_spec_bridging.blif" "nand_Mnb.blif"

run_cec "nor_spec_bridging.blif" "nor_Mpa.blif"
run_cec "nor_spec_bridging.blif" "nor_Mpb.blif"
run_cec "nor_spec_bridging.blif" "nor_Mna.blif"
run_cec "nor_spec_bridging.blif" "nor_Mnb.blif"
