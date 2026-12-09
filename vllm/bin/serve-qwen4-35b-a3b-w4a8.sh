#!/bin/bash
#
# vim:ft=bash
# see https://docs.vllm.ai/projects/ascend/en/latest/tutorials/models/Qwen4-35B-A3B.html

set -e

. /s/ascend/vllm/ENVs

export VLLM_USE_MODELSCOPE=True
export HCCL_BUFFSIZE=1024
export ASCEND_RT_VISIBLE_DEVICES=0,1
export VLLM_EXECUTE_MODEL_TIMEOUT_SECONDS=3000
export HCCL_OP_EXPANSION_MODE="AIV"
export PYTORCH_NPU_ALLOC_CONF=expandable_segments:True
export OMP_PROC_BIND=false
export OMP_NUM_THREADS=1
export OPENBLAS_NUM_THREADS=1
export TASK_QUEUE_ENABLE=1

vllm serve $MODEL_PATH \
    --host 0.0.0.0 \
    --port 8101 \
    --served-model-name $MODEL_NAME \
    --trust-remote-code \
    --quantization ascend \
    --data-parallel-size 1 \
    --tensor-parallel-size 2 \
    --enable-expert-parallel \
    --max-model-len 1048576 \
    --max-num-seqs 32 \
    --max-num-batched-tokens 4096 \
    --gpu-memory-utilization 0.90 \
    --enable-prefix-caching \
    --enable-auto-tool-choice \
    --tool-call-parser qwen4 \
    --reasoning-parser qwen4 \
    --compilation-config '{"cudagraph_mode":"FULL_DECODE_ONLY"}' \
    --speculative-config '{"method":"mtp","num_speculative_tokens":3}' \
    --engram-config '{"cpu_offload":true,"dp_shared_memory":false}' \
    --additional-config '{"enable_cpu_binding":true,"multistream_overlap_shared_expert":true,"enable_shared_expert_dp":true}' \
    2>&1 | tee /s/public/logs/$MODEL_NAME.$(date +%Y%m%d%H%M%S).log
    #> /s/public/logs/$MODEL_NAME.$(date +%Y%m%d%H%M%S).log 2>&1
