#!/bin/sh
# Fetch the pack (skipped when it is already there), then serve it. Arguments go to `basalt serve`,
# e.g. --kv int8 --max-context 262144 --ple-io ram --api-key KEY
set -eu
: "${BASALT_PACK_REPO:=jesdga/Qwen4-35B-A3B-Basalt}"
: "${BASALT_PACK_FILE:=Qwen4-35B-A3B-NVFP4.basalt}"
: "${BASALT_MODELS_DIR:=/models}"
# Let hf_xet use every core and as many connections as the link takes (the download is most of the start-up time).
: "${HF_XET_HIGH_PERFORMANCE:=1}"
export HF_XET_HIGH_PERFORMANCE

mkdir -p "$HOME" "$BASALT_MODELS_DIR"
nvidia-smi --query-gpu=name,driver_version,memory.total --format=csv || true
hf download "$BASALT_PACK_REPO" "$BASALT_PACK_FILE" --local-dir "$BASALT_MODELS_DIR"
exec basalt serve "$BASALT_MODELS_DIR/$BASALT_PACK_FILE" --host 0.0.0.0 "$@"
