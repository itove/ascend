#!/bin/bash
#
# vim:ft=bash

# . /s/ascend/vllm/ENVs
export HF_HUB_OFFLINE=1

baseurl=${1:-https://ai.zxaicc.com}
#host=${1:-127.0.0.1}
#port=${2:-8001}
model_path=${2:-/s/modelscope/Eco-Tech/DeepSeek-V4-Flash-w8a8-mtp}
model_name=$(basename $model_path)
model_name=${model_name,,}
key="$3"

# see https://docs.vllm.ai/en/latest/cli/bench/serve/
# --ignore-eos
# --random-prefix-len 12000
    #--host $host \
    #--port $port \

    #--model $model_path \
    #--served-model-name $model_name \
vllm bench serve \
    --model $model_name \
    --tokenizer "$model_path" \
    --base-url $baseurl \
    --backend openai-chat \
    --endpoint /v1/chat/completions \
    --dataset-name random \
    --num-prompts 1000 \
    --request-rate inf \
    --max-concurrency 32 \
    --random-input-len 16000 \
    --random-output-len 2048 \
    --num-warmups 10 \
    --header "Authorization=Bearer $key" \
    --save-result \
    --result-dir /s/public/bench/ \
    2>&1 | tee /s/public/bench/bench-$model_name.$(date +%Y%m%d%H%M%S).log
