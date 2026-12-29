# test-1

## Environment
# CANN :9.2.1
# Firmware: 9.2.0.2.200
# Driver: 26.2.rc1

## Run
```
CONTAINER_NAME=deepseek-v4.1-flash-1214 DOCKER_IMAGE_TAG=v0.35.0rc1 /mnt/s/ascend/vllm/bin/docker-run.sh
```

```
#!/bin/bash
#
# vim:ft=bash

set -euo pipefail

. /s/ascend/vllm/ENVs

export VLLM_ENGINE_READY_TIMEOUT_S=36000
export PYTORCH_NPU_ALLOC_CONF=expandable_segments:True
export HCCL_BUFFSIZE=256
export HCCL_OP_EXPANSION_MODE="AIV"

export OMP_PROC_BIND=false
export OMP_NUM_THREADS=4

        # "enable_shared_expert_dp":true,
vllm serve "$MODEL_PATH" \
    --host 0.0.0.0 \
    --port 8900 \
    --max-model-len 150000 \
    --max-num-batched-tokens 8192 \
    --served-model-name "$MODEL_NAME" \
    --gpu-memory-utilization 0.9 \
    --max-num-seqs 32 \
    --data-parallel-size 1 \
    --tensor-parallel-size 8 \
    --enable-expert-parallel \
    --tokenizer-mode deepseek_v41 \
    --reasoning-parser deepseek_v41 \
    --tool-call-parser deepseek_v41 \
    --enable-auto-tool-choice \
    --safetensors-load-strategy lazy \
    --model-loader-extra-config='{"enable_multithread_load": true, "num_threads": 16}' \
    --quantization ascend \
    --block-size 128 \
    --speculative-config '{"num_speculative_tokens": 3,"method": "dspark","draft_sample_method":"greedy","enforce_eager": false}' \
    --compilation-config '{"cudagraph_mode":"FULL_DECODE_ONLY"}' \
    --async-scheduling \
    --additional-config '{
        "ascend_compilation_config":{
            "enable_npugraph_ex":true,
            "enable_static_kernel":false
        },
        "enable_cpu_binding":true,
        "enable_flashcomm1":true,
        "multistream_overlap_shared_expert": true
    }' \
    2>&1 | tee /s/public/logs/$MODEL_NAME.$(date +%Y%m%d%H%M%S).log
    #> /s/public/logs/$MODEL_NAME.$(date +%Y%m%d%H%M%S).log 2>&1
```

```
Module torchcodec.decoders was found but failed to import
Traceback (most recent call last):
  File "/vllm-workspace/vllm/vllm/utils/import_utils.py", line 413, in _has_module
    if importlib.util.find_spec(module_name) is None:
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib.util>", line 91, in find_spec
ModuleNotFoundError: No module named 'torchcodec'
FlashInfer kernels are disabled: flashinfer-cubin is not installed and nvcc (CUDA_HOME, CUDA_PATH, PATH or /usr/local/cuda) or ninja (PATH) is missing. Set CUDA_HOME to a CUDA toolkit and put ninja on PATH, or run `vllm download-kernels`.
The kv-cache-dtype 'fp8' already exists and will be overwritten by handler <class 'vllm_ascend.core.kv_cache_dtype_handlers.Fp8AscendHandler'>.
(APIServer pid=171) INFO 12-29 12:45:52 [startup.py:38] 
(APIServer pid=171) INFO 12-29 12:45:52 [startup.py:38]        █     █     █▄   ▄█
(APIServer pid=171) INFO 12-29 12:45:52 [startup.py:38]  ▄▄ ▄█ █     █     █ ▀▄▀ █  version 0.35.0
(APIServer pid=171) INFO 12-29 12:45:52 [startup.py:38]   █▄█▀ █     █     █     █  model   /s/modelscope/Eco-Tech/DeepSeek-V4.1-Flash-1214-w4a8/
(APIServer pid=171) INFO 12-29 12:45:52 [startup.py:38]    ▀▀  ▀▀▀▀▀ ▀▀▀▀▀ ▀     ▀
(APIServer pid=171) INFO 12-29 12:45:52 [startup.py:38] 
(APIServer pid=171) INFO 12-29 12:45:52 [startup.py:96] non-default args: {'model_tag': '/s/modelscope/Eco-Tech/DeepSeek-V4.1-Flash-1214-w4a8/', 'enable_auto_tool_choice': True, 'tool_call_parser': 'deepseek_v41', 'host': '0.0.0.0', 'port': 8900, 'model': '/s/modelscope/Eco-Tech/DeepSeek-V4.1-Flash-1214-w4a8/', 'tokenizer_mode': 'deepseek_v41', 'max_model_len': 150000, 'quantization': 'ascend', 'served_model_name': ['deepseek-v4.1-flash-1214-w4a8'], 'safetensors_load_strategy': 'lazy', 'model_loader_extra_config': {'enable_multithread_load': True, 'num_threads': 16}, 'reasoning_parser': 'deepseek_v41', 'tensor_parallel_size': 8, 'enable_expert_parallel': True, 'block_size': 128, 'gpu_memory_utilization': 0.9, 'max_num_batched_tokens': 8192, 'max_num_seqs': 32, 'async_scheduling': True, 'speculative_config': {'num_speculative_tokens': 3, 'method': 'dspark', 'draft_sample_method': 'greedy', 'enforce_eager': False}, 'compilation_config': {'mode': None, 'debug_dump_path': None, 'cache_dir': '', 'compile_cache_save_format': 'binary', 'backend': 'vllm_ascend.compilation.compiler_interface.AscendCompiler', 'custom_ops': [], 'ir_enable_torch_wrap': None, 'splitting_ops': None, 'compile_mm_encoder': False, 'cudagraph_mm_encoder': False, 'encoder_cudagraph_token_budgets': [], 'encoder_cudagraph_max_token_budget': 5120, 'encoder_cudagraph_max_vision_items_per_batch': 0, 'encoder_cudagraph_max_frames_per_batch': None, 'cudagraph_decoder_replay': True, 'decoder_replay_cudagraph_capture_sizes': [], 'decoder_replay_trim_threshold': 768, 'compile_sizes': None, 'compile_ranges_endpoints': None, 'inductor_compile_config': {'enable_auto_functionalized_v2': False, 'combo_kernels': True, 'benchmark_combo_kernel': True}, 'inductor_passes': {}, 'cudagraph_mode': <CUDAGraphMode.FULL_DECODE_ONLY: (2, 0)>, 'use_breakable_cudagraph': None, 'cudagraph_num_of_warmups': 0, 'cudagraph_capture_sizes': None, 'prefill_cudagraph_capture_token_sizes': None, 'max_prefill_cudagraph_capture_tokens': None, 'decode_cudagraph_capture_request_sizes': None, 'max_decode_cudagraph_capture_requests': None, 'max_decode_cudagraph_capture_tokens': None, 'cudagraph_copy_inputs': False, 'cudagraph_specialize_lora': True, 'use_inductor_graph_partition': None, 'pass_config': {}, 'max_cudagraph_capture_size': None, 'dynamic_shapes_config': {'type': <DynamicShapesType.BACKED: 'backed'>, 'evaluate_guards': False, 'assume_32_bit_indexing': False}, 'local_cache_dir': None, 'fast_moe_cold_start': None, 'static_all_moe_layers': []}, 'additional_config': {'ascend_compilation_config': {'enable_npugraph_ex': True, 'enable_static_kernel': False}, 'enable_cpu_binding': True, 'enable_flashcomm1': True, 'multistream_overlap_shared_expert': True}}
(APIServer pid=171) INFO 12-29 12:46:15 [model.py:788] Resolved architecture: DeepseekV41ForCausalLM
(APIServer pid=171) INFO 12-29 12:46:15 [model.py:2434] Using max model len 150000
(APIServer pid=171) INFO 12-29 12:46:18 [model.py:788] Resolved architecture: DeepseekV41ForCausalLM
(APIServer pid=171) INFO 12-29 12:46:18 [model.py:2434] Using max model len 1048576
(APIServer pid=171) INFO 12-29 12:46:41 [speculative.py:1628] Overriding draft model max model len from 1048576 to 150000
(APIServer pid=171) INFO 12-29 12:47:23 [scheduler.py:394] Chunked prefill is enabled with max_num_batched_tokens=8192.
(APIServer pid=171) INFO 12-29 12:47:23 [vllm.py:1604] Resolved Engram configuration: EngramConfig(cpu_offload=True, disk_offload=False, embedding_across_dp=False, dp_shared_memory=False, use_thp=False, peer_group_size=0, peer_group_transport='nvlink', peer_group_fetch='sync', peer_group_rdma_inflight=8, peer_group_thp_dir=None, peer_group_store=None)
(APIServer pid=171) INFO 12-29 12:47:23 [kernel.py:601] Final IR op priority after setting platform defaults: IrOpPriorityConfig(rms_norm=['native'], fused_add_rms_norm=['native'], gelu_and_mul_sparse=['native'], rotary_embedding=['native'], rotary_embedding_query_only=['native'])
(APIServer pid=171) WARNING 12-29 12:47:23 [vllm.py:2799] cudagraph_capture_sizes and max_cudagraph_capture_size are deprecated. Set the token counts of prefill CUDA graphs with prefill_cudagraph_capture_token_sizes or max_prefill_cudagraph_capture_tokens, and the request counts of decode CUDA graphs with decode_cudagraph_capture_request_sizes or max_decode_cudagraph_capture_requests.
(APIServer pid=171) WARNING 12-29 12:47:23 [platform.py:1245] Speculative quantization is set but Ascend automatically uses the main model's quantization method. parameter=quantization, action: resetting to None. 
(APIServer pid=171) INFO 12-29 12:47:23 [platform.py:1404] The timeout interval of the HCCL operator is 1836s. Timeout in seconds for execute_model RPC calls in multiprocessing must be greater than 1836s, Set VLLM_EXECUTE_MODEL_TIMEOUT_SECONDS=3000
INFO 12-29 12:47:23 [config.py:642] [vllm-ascend] [observability] - [runtime_config] bootstrap defaults (+ overlay) path=/workspace/runtime/config/runtime_config.json will_persist=False (overwrites existing file when persisting)
INFO 12-29 12:47:23 [config.py:549] [vllm-ascend] [observability] - [runtime_config] path=/workspace/runtime/config/runtime_config.json explicit_path=False report_dir=/workspace/runtime/report hot_reload=False persisted=False
INFO 12-29 12:47:23 [config.py:563] [vllm-ascend] [observability] - [runtime_config] hot-reload disabled (set additional_config.runtime_config_hot_reload=true to enable; dump.manual_dump also requires hot-reload)
INFO 12-29 12:47:23 [logger.py:158] [vllm-ascend] - [ascend_log] applied level=INFO debug=[] modules={}
(APIServer pid=171) INFO 12-29 12:47:23 [ascend_config.py:1066] FlashComm1 is enabled.
(APIServer pid=171) WARNING 12-29 12:47:24 [platform.py:1885] The torch.compile model compilation path and all compiler fusion passes in vLLM Ascend are deprecated and planned for removal in the next vLLM Ascend release. See RFC #21081 for the removal plan at https://github.com/vllm-project/vllm-ascend/issues/21081
(APIServer pid=171) INFO 12-29 12:47:24 [platform.py:2171] Set PYTORCH_NPU_ALLOC_CONF=expandable_segments:True
(APIServer pid=171) INFO 12-29 12:47:24 [compilation.py:446] Enabled custom fusions: norm_quant, act_quant
(APIServer pid=171) INFO 12-29 12:47:29 [numa_utils.py:575] Automatic NUMA binding unavailable on this host; starting unbound. Enable debug logging for the skip reason.
/usr/local/python3.12.13/lib/python3.12/site-packages/fla_npu_opp_env.py:149: RuntimeWarning: fla_npu: normalized package-local ASCEND_CUSTOM_OPP_PATH entries to overlay-first vendor order and removed legacy OPP-root/op_api-lib entries.
  _normalize_custom_opp_path(vendor_dirs)
/usr/local/python3.12.13/lib/python3.12/site-packages/fla_npu_opp_env.py:149: RuntimeWarning: fla_npu: normalized package-local ASCEND_CUSTOM_OPP_PATH entries to overlay-first vendor order and removed legacy OPP-root/op_api-lib entries.
  _normalize_custom_opp_path(vendor_dirs)
Module torchcodec.decoders was found but failed to import
Traceback (most recent call last):
  File "/vllm-workspace/vllm/vllm/utils/import_utils.py", line 413, in _has_module
    if importlib.util.find_spec(module_name) is None:
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib.util>", line 91, in find_spec
ModuleNotFoundError: No module named 'torchcodec'
FlashInfer kernels are disabled: flashinfer-cubin is not installed and nvcc (CUDA_HOME, CUDA_PATH, PATH or /usr/local/cuda) or ninja (PATH) is missing. Set CUDA_HOME to a CUDA toolkit and put ninja on PATH, or run `vllm download-kernels`.
(APIServer pid=171) INFO 12-29 12:47:48 [base.py:333] Multi-modal warmup completed in 0.073s
INFO 12-29 12:47:48 [logger.py:158] [vllm-ascend] - [ascend_log] applied level=INFO debug=[] modules={}
(EngineCore pid=469) INFO 12-29 12:47:49 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.bigtensorloader.bigtensorloader.BigTensorLoader'>` with load format `bigtensorloader`
(EngineCore pid=469) INFO 12-29 12:47:49 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.netloader.netloader.ModelNetLoaderElastic'>` with load format `netloader`
(EngineCore pid=469) INFO 12-29 12:47:49 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.rfork.rfork_loader.RForkModelLoader'>` with load format `rfork`
(EngineCore pid=469) INFO 12-29 12:47:49 [core.py:156] Initializing a V1 LLM engine (v0.35.0) with config: model='/s/modelscope/Eco-Tech/DeepSeek-V4.1-Flash-1214-w4a8/', speculative_config=SpeculativeConfig(method='dspark', model='/s/modelscope/Eco-Tech/DeepSeek-V4.1-Flash-1214-w4a8/', num_spec_tokens=3), tokenizer='/s/modelscope/Eco-Tech/DeepSeek-V4.1-Flash-1214-w4a8/', skip_tokenizer_init=False, tokenizer_mode=deepseek_v41, revision=None, tokenizer_revision=None, trust_remote_code=False, dtype=torch.bfloat16, max_seq_len=150000, download_dir=None, load_format=auto, tensor_parallel_size=8, pipeline_parallel_size=1, data_parallel_size=1, decode_context_parallel_size=1, dcp_comm_backend=ag_rs, disable_custom_all_reduce=True, quantization=ascend, quantization_config=None, enforce_eager=False, aux_output_config=AuxOutputConfig(enable_return_routed_experts=False, max_bytes=None), kv_cache_dtype=auto, device_config=npu, structured_outputs_config=StructuredOutputsConfig(backend='auto', disable_any_whitespace=False, disable_additional_properties=False, reasoning_parser='deepseek_v41', reasoning_parser_plugin='', enable_in_reasoning=False), observability_config=ObservabilityConfig(show_hidden_metrics_for_version=None, otlp_traces_endpoint=None, collect_detailed_traces=None, per_request_spec_decode_metrics='none', kv_cache_metrics=False, kv_cache_metrics_sample=0.01, custom_histogram_buckets=None, cudagraph_metrics=False, enable_layerwise_nvtx_tracing=False, enable_mfu_metrics=False, enable_mm_processor_stats=False, enable_logging_iteration_details=False, jit_monitor_mode='warn', jit_monitor_verbose=False), seed=0, served_model_name=deepseek-v4.1-flash-1214-w4a8, enable_prefix_caching=True, enable_chunked_prefill=True, pooler_config=None, compilation_config={'mode': <CompilationMode.VLLM_COMPILE: 3>, 'debug_dump_path': None, 'cache_dir': '', 'compile_cache_save_format': 'binary', 'backend': 'vllm_ascend.compilation.compiler_interface.AscendCompiler', 'custom_ops': ['all'], 'ir_enable_torch_wrap': False, 'splitting_ops': [], 'compile_mm_encoder': False, 'cudagraph_mm_encoder': False, 'encoder_cudagraph_token_budgets': [], 'encoder_cudagraph_max_token_budget': 5120, 'encoder_cudagraph_max_vision_items_per_batch': 0, 'encoder_cudagraph_max_frames_per_batch': None, 'cudagraph_decoder_replay': True, 'decoder_replay_cudagraph_capture_sizes': [], 'decoder_replay_trim_threshold': 768, 'compile_sizes': [], 'compile_ranges_endpoints': [8192], 'inductor_compile_config': {'enable_auto_functionalized_v2': False, 'combo_kernels': True, 'benchmark_combo_kernel': True}, 'inductor_passes': {}, 'cudagraph_mode': <CUDAGraphMode.FULL_DECODE_ONLY: (2, 0)>, 'use_breakable_cudagraph': False, 'cudagraph_num_of_warmups': 1, 'cudagraph_capture_sizes': [4, 8, 16, 24, 32, 40, 48, 56, 64, 72, 80, 88, 96, 104, 112, 120, 128], 'prefill_cudagraph_capture_token_sizes': [8, 16, 24, 32, 40, 48, 56, 64, 72, 80, 88, 96, 104, 112, 120, 128], 'max_prefill_cudagraph_capture_tokens': 128, 'decode_cudagraph_capture_request_sizes': [1, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 32], 'max_decode_cudagraph_capture_requests': 32, 'max_decode_cudagraph_capture_tokens': None, 'cudagraph_copy_inputs': False, 'cudagraph_specialize_lora': True, 'use_inductor_graph_partition': False, 'pass_config': {'fuse_norm_quant': True, 'fuse_act_quant': True, 'fuse_attn_quant': False, 'fuse_allreduce_rms': False, 'enable_qk_norm_rope_fusion': False, 'fuse_rope_kvcache_cat_mla': False, 'fuse_act_padding': False, 'fuse_qk_norm_rope_kvcache': False}, 'max_cudagraph_capture_size': 128, 'dynamic_shapes_config': {'type': <DynamicShapesType.BACKED: 'backed'>, 'evaluate_guards': False, 'assume_32_bit_indexing': False}, 'local_cache_dir': None, 'fast_moe_cold_start': False, 'static_all_moe_layers': []}, kernel_config=KernelConfig(ir_op_priority=IrOpPriorityConfig(rms_norm=['native'], fused_add_rms_norm=['native'], gelu_and_mul_sparse=['native'], rotary_embedding=['native'], rotary_embedding_query_only=['native']), enable_flashinfer_autotune=True, enable_flashinfer_mm_encoder_autotune=False, enable_rocm_segmented_attn_autotune=False, enable_rocm_aiter_gemm_warmup=False, enable_cutedsl_warmup=True, enable_jit_warmup=True, monokernel=False, moe_backend='auto', step5_attention_backend='native', sparse_indexer_topk_backend='auto', flashinfer_sparse_mla_kernel='auto', linear_backend='auto', linear_backend_per_quant=None, rdna_hybrid_w4a16_prefill_dequant='disable', b12x_moe_uncompressed_scales=False)
(EngineCore pid=469) INFO 12-29 12:47:49 [multiproc_executor.py:192] DP group leader: node_rank=0, node_rank_within_dp=0, master_addr=127.0.0.1, mq_connect_ip=172.20.116.128 (local), world_size=8, local_world_size=8
Module torchcodec.decoders was found but failed to import
Traceback (most recent call last):
  File "/vllm-workspace/vllm/vllm/utils/import_utils.py", line 413, in _has_module
    if importlib.util.find_spec(module_name) is None:
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib.util>", line 91, in find_spec
ModuleNotFoundError: No module named 'torchcodec'
Module torchcodec.decoders was found but failed to import
Traceback (most recent call last):
  File "/vllm-workspace/vllm/vllm/utils/import_utils.py", line 413, in _has_module
    if importlib.util.find_spec(module_name) is None:
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib.util>", line 91, in find_spec
ModuleNotFoundError: No module named 'torchcodec'
Module torchcodec.decoders was found but failed to import
Traceback (most recent call last):
  File "/vllm-workspace/vllm/vllm/utils/import_utils.py", line 413, in _has_module
    if importlib.util.find_spec(module_name) is None:
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib.util>", line 91, in find_spec
ModuleNotFoundError: No module named 'torchcodec'
Module torchcodec.decoders was found but failed to import
Traceback (most recent call last):
  File "/vllm-workspace/vllm/vllm/utils/import_utils.py", line 413, in _has_module
    if importlib.util.find_spec(module_name) is None:
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib.util>", line 91, in find_spec
ModuleNotFoundError: No module named 'torchcodec'
Module torchcodec.decoders was found but failed to import
Traceback (most recent call last):
  File "/vllm-workspace/vllm/vllm/utils/import_utils.py", line 413, in _has_module
    if importlib.util.find_spec(module_name) is None:
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib.util>", line 91, in find_spec
ModuleNotFoundError: No module named 'torchcodec'
Module torchcodec.decoders was found but failed to import
Traceback (most recent call last):
  File "/vllm-workspace/vllm/vllm/utils/import_utils.py", line 413, in _has_module
    if importlib.util.find_spec(module_name) is None:
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib.util>", line 91, in find_spec
ModuleNotFoundError: No module named 'torchcodec'
Module torchcodec.decoders was found but failed to import
Traceback (most recent call last):
  File "/vllm-workspace/vllm/vllm/utils/import_utils.py", line 413, in _has_module
    if importlib.util.find_spec(module_name) is None:
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib.util>", line 91, in find_spec
ModuleNotFoundError: No module named 'torchcodec'
Module torchcodec.decoders was found but failed to import
Traceback (most recent call last):
  File "/vllm-workspace/vllm/vllm/utils/import_utils.py", line 413, in _has_module
    if importlib.util.find_spec(module_name) is None:
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib.util>", line 91, in find_spec
ModuleNotFoundError: No module named 'torchcodec'
FlashInfer kernels are disabled: flashinfer-cubin is not installed and nvcc (CUDA_HOME, CUDA_PATH, PATH or /usr/local/cuda) or ninja (PATH) is missing. Set CUDA_HOME to a CUDA toolkit and put ninja on PATH, or run `vllm download-kernels`.
FlashInfer kernels are disabled: flashinfer-cubin is not installed and nvcc (CUDA_HOME, CUDA_PATH, PATH or /usr/local/cuda) or ninja (PATH) is missing. Set CUDA_HOME to a CUDA toolkit and put ninja on PATH, or run `vllm download-kernels`.
FlashInfer kernels are disabled: flashinfer-cubin is not installed and nvcc (CUDA_HOME, CUDA_PATH, PATH or /usr/local/cuda) or ninja (PATH) is missing. Set CUDA_HOME to a CUDA toolkit and put ninja on PATH, or run `vllm download-kernels`.
FlashInfer kernels are disabled: flashinfer-cubin is not installed and nvcc (CUDA_HOME, CUDA_PATH, PATH or /usr/local/cuda) or ninja (PATH) is missing. Set CUDA_HOME to a CUDA toolkit and put ninja on PATH, or run `vllm download-kernels`.
FlashInfer kernels are disabled: flashinfer-cubin is not installed and nvcc (CUDA_HOME, CUDA_PATH, PATH or /usr/local/cuda) or ninja (PATH) is missing. Set CUDA_HOME to a CUDA toolkit and put ninja on PATH, or run `vllm download-kernels`.
FlashInfer kernels are disabled: flashinfer-cubin is not installed and nvcc (CUDA_HOME, CUDA_PATH, PATH or /usr/local/cuda) or ninja (PATH) is missing. Set CUDA_HOME to a CUDA toolkit and put ninja on PATH, or run `vllm download-kernels`.
FlashInfer kernels are disabled: flashinfer-cubin is not installed and nvcc (CUDA_HOME, CUDA_PATH, PATH or /usr/local/cuda) or ninja (PATH) is missing. Set CUDA_HOME to a CUDA toolkit and put ninja on PATH, or run `vllm download-kernels`.
FlashInfer kernels are disabled: flashinfer-cubin is not installed and nvcc (CUDA_HOME, CUDA_PATH, PATH or /usr/local/cuda) or ninja (PATH) is missing. Set CUDA_HOME to a CUDA toolkit and put ninja on PATH, or run `vllm download-kernels`.
(VllmWorker-4 pid=510) INFO 12-29 12:48:12 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.bigtensorloader.bigtensorloader.BigTensorLoader'>` with load format `bigtensorloader`
(VllmWorker-4 pid=510) INFO 12-29 12:48:12 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.netloader.netloader.ModelNetLoaderElastic'>` with load format `netloader`
(VllmWorker-4 pid=510) INFO 12-29 12:48:12 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.rfork.rfork_loader.RForkModelLoader'>` with load format `rfork`
(VllmWorker-3 pid=506) INFO 12-29 12:48:12 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.bigtensorloader.bigtensorloader.BigTensorLoader'>` with load format `bigtensorloader`
(VllmWorker-3 pid=506) INFO 12-29 12:48:12 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.netloader.netloader.ModelNetLoaderElastic'>` with load format `netloader`
(VllmWorker-3 pid=506) INFO 12-29 12:48:12 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.rfork.rfork_loader.RForkModelLoader'>` with load format `rfork`
(VllmWorker-5 pid=508) INFO 12-29 12:48:13 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.bigtensorloader.bigtensorloader.BigTensorLoader'>` with load format `bigtensorloader`
(VllmWorker-5 pid=508) INFO 12-29 12:48:13 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.netloader.netloader.ModelNetLoaderElastic'>` with load format `netloader`
(VllmWorker-5 pid=508) INFO 12-29 12:48:13 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.rfork.rfork_loader.RForkModelLoader'>` with load format `rfork`
(VllmWorker-7 pid=509) INFO 12-29 12:48:13 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.bigtensorloader.bigtensorloader.BigTensorLoader'>` with load format `bigtensorloader`
(VllmWorker-7 pid=509) INFO 12-29 12:48:13 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.netloader.netloader.ModelNetLoaderElastic'>` with load format `netloader`
(VllmWorker-2 pid=505) INFO 12-29 12:48:13 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.bigtensorloader.bigtensorloader.BigTensorLoader'>` with load format `bigtensorloader`
(VllmWorker-2 pid=505) INFO 12-29 12:48:13 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.netloader.netloader.ModelNetLoaderElastic'>` with load format `netloader`
(VllmWorker-1 pid=504) INFO 12-29 12:48:13 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.bigtensorloader.bigtensorloader.BigTensorLoader'>` with load format `bigtensorloader`
(VllmWorker-1 pid=504) INFO 12-29 12:48:13 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.netloader.netloader.ModelNetLoaderElastic'>` with load format `netloader`
(VllmWorker-7 pid=509) INFO 12-29 12:48:13 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.rfork.rfork_loader.RForkModelLoader'>` with load format `rfork`
(VllmWorker-2 pid=505) INFO 12-29 12:48:13 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.rfork.rfork_loader.RForkModelLoader'>` with load format `rfork`
(VllmWorker-1 pid=504) INFO 12-29 12:48:13 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.rfork.rfork_loader.RForkModelLoader'>` with load format `rfork`
(VllmWorker-0 pid=503) INFO 12-29 12:48:14 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.bigtensorloader.bigtensorloader.BigTensorLoader'>` with load format `bigtensorloader`
(VllmWorker-0 pid=503) INFO 12-29 12:48:14 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.netloader.netloader.ModelNetLoaderElastic'>` with load format `netloader`
(VllmWorker-0 pid=503) INFO 12-29 12:48:14 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.rfork.rfork_loader.RForkModelLoader'>` with load format `rfork`
(VllmWorker-6 pid=507) INFO 12-29 12:48:14 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.bigtensorloader.bigtensorloader.BigTensorLoader'>` with load format `bigtensorloader`
(VllmWorker-6 pid=507) INFO 12-29 12:48:14 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.netloader.netloader.ModelNetLoaderElastic'>` with load format `netloader`
(VllmWorker-6 pid=507) INFO 12-29 12:48:14 [__init__.py:116] Registered model loader `<class 'vllm_ascend.model_loader.rfork.rfork_loader.RForkModelLoader'>` with load format `rfork`
/vllm-workspace/vllm/vllm/triton_utils/dispatcher.py:219: FutureWarning: `torch.distributed.reduce_op` is deprecated, please use `torch.distributed.ReduceOp` instead
  instance_dict = vars(value)
/vllm-workspace/vllm/vllm/triton_utils/dispatcher.py:219: FutureWarning: `torch.distributed.reduce_op` is deprecated, please use `torch.distributed.ReduceOp` instead
  instance_dict = vars(value)
/vllm-workspace/vllm/vllm/triton_utils/dispatcher.py:219: FutureWarning: `torch.distributed.reduce_op` is deprecated, please use `torch.distributed.ReduceOp` instead
  instance_dict = vars(value)
/vllm-workspace/vllm/vllm/triton_utils/dispatcher.py:219: FutureWarning: `torch.distributed.reduce_op` is deprecated, please use `torch.distributed.ReduceOp` instead
  instance_dict = vars(value)
/vllm-workspace/vllm/vllm/triton_utils/dispatcher.py:219: FutureWarning: `torch.distributed.reduce_op` is deprecated, please use `torch.distributed.ReduceOp` instead
  instance_dict = vars(value)
/vllm-workspace/vllm/vllm/triton_utils/dispatcher.py:219: FutureWarning: `torch.distributed.reduce_op` is deprecated, please use `torch.distributed.ReduceOp` instead
  instance_dict = vars(value)
/vllm-workspace/vllm/vllm/triton_utils/dispatcher.py:219: FutureWarning: `torch.distributed.reduce_op` is deprecated, please use `torch.distributed.ReduceOp` instead
  instance_dict = vars(value)
/vllm-workspace/vllm/vllm/triton_utils/dispatcher.py:219: FutureWarning: `torch.distributed.reduce_op` is deprecated, please use `torch.distributed.ReduceOp` instead
  instance_dict = vars(value)
(VllmWorker-3 pid=506) WARNING 12-29 12:48:16 [cache.py:144] The kv-cache-dtype 'fp8' already exists and will be overwritten by handler <class 'vllm_ascend.core.kv_cache_dtype_handlers.Fp8AscendHandler'>.
(VllmWorker-4 pid=510) WARNING 12-29 12:48:16 [cache.py:144] The kv-cache-dtype 'fp8' already exists and will be overwritten by handler <class 'vllm_ascend.core.kv_cache_dtype_handlers.Fp8AscendHandler'>.
(VllmWorker-5 pid=508) WARNING 12-29 12:48:16 [cache.py:144] The kv-cache-dtype 'fp8' already exists and will be overwritten by handler <class 'vllm_ascend.core.kv_cache_dtype_handlers.Fp8AscendHandler'>.
(VllmWorker-7 pid=509) WARNING 12-29 12:48:16 [cache.py:144] The kv-cache-dtype 'fp8' already exists and will be overwritten by handler <class 'vllm_ascend.core.kv_cache_dtype_handlers.Fp8AscendHandler'>.
(VllmWorker-2 pid=505) WARNING 12-29 12:48:16 [cache.py:144] The kv-cache-dtype 'fp8' already exists and will be overwritten by handler <class 'vllm_ascend.core.kv_cache_dtype_handlers.Fp8AscendHandler'>.
(VllmWorker-1 pid=504) WARNING 12-29 12:48:16 [cache.py:144] The kv-cache-dtype 'fp8' already exists and will be overwritten by handler <class 'vllm_ascend.core.kv_cache_dtype_handlers.Fp8AscendHandler'>.
(VllmWorker-0 pid=503) WARNING 12-29 12:48:17 [cache.py:144] The kv-cache-dtype 'fp8' already exists and will be overwritten by handler <class 'vllm_ascend.core.kv_cache_dtype_handlers.Fp8AscendHandler'>.
(VllmWorker-6 pid=507) WARNING 12-29 12:48:17 [cache.py:144] The kv-cache-dtype 'fp8' already exists and will be overwritten by handler <class 'vllm_ascend.core.kv_cache_dtype_handlers.Fp8AscendHandler'>.
INFO 12-29 12:48:22 [logger.py:158] [vllm-ascend] - [ascend_log] applied level=INFO debug=[] modules={}
(VllmWorker-1 pid=504) INFO 12-29 12:48:22 [ascend_config.py:1066] FlashComm1 is enabled.
INFO 12-29 12:48:22 [logger.py:158] [vllm-ascend] - [ascend_log] applied level=INFO debug=[] modules={}
(VllmWorker-2 pid=505) INFO 12-29 12:48:22 [ascend_config.py:1066] FlashComm1 is enabled.
INFO 12-29 12:48:22 [logger.py:158] [vllm-ascend] - [ascend_log] applied level=INFO debug=[] modules={}
INFO 12-29 12:48:22 [logger.py:158] [vllm-ascend] - [ascend_log] applied level=INFO debug=[] modules={}
INFO 12-29 12:48:22 [logger.py:158] [vllm-ascend] - [ascend_log] applied level=INFO debug=[] modules={}
(VllmWorker-4 pid=510) INFO 12-29 12:48:22 [ascend_config.py:1066] FlashComm1 is enabled.
(VllmWorker-5 pid=508) INFO 12-29 12:48:22 [ascend_config.py:1066] FlashComm1 is enabled.
(VllmWorker-3 pid=506) INFO 12-29 12:48:22 [ascend_config.py:1066] FlashComm1 is enabled.
INFO 12-29 12:48:22 [logger.py:158] [vllm-ascend] - [ascend_log] applied level=INFO debug=[] modules={}
(VllmWorker-0 pid=503) INFO 12-29 12:48:22 [ascend_config.py:1066] FlashComm1 is enabled.
INFO 12-29 12:48:23 [logger.py:158] [vllm-ascend] - [ascend_log] applied level=INFO debug=[] modules={}
(VllmWorker-6 pid=507) INFO 12-29 12:48:23 [ascend_config.py:1066] FlashComm1 is enabled.
INFO 12-29 12:48:23 [logger.py:158] [vllm-ascend] - [ascend_log] applied level=INFO debug=[] modules={}
(VllmWorker-7 pid=509) INFO 12-29 12:48:23 [ascend_config.py:1066] FlashComm1 is enabled.
(Worker pid=504) INFO 12-29 12:48:25 [parallel_state.py:1981] world_size=8 rank=1 local_rank=1 distributed_init_method=file:///tmp/vllm_dist_719af97b72a64caaa6ed2634fb2ffa83 backend=hccl
(Worker pid=505) INFO 12-29 12:48:25 [parallel_state.py:1981] world_size=8 rank=2 local_rank=2 distributed_init_method=file:///tmp/vllm_dist_719af97b72a64caaa6ed2634fb2ffa83 backend=hccl
(Worker pid=510) INFO 12-29 12:48:25 [parallel_state.py:1981] world_size=8 rank=4 local_rank=4 distributed_init_method=file:///tmp/vllm_dist_719af97b72a64caaa6ed2634fb2ffa83 backend=hccl
(Worker pid=506) INFO 12-29 12:48:25 [parallel_state.py:1981] world_size=8 rank=3 local_rank=3 distributed_init_method=file:///tmp/vllm_dist_719af97b72a64caaa6ed2634fb2ffa83 backend=hccl
(Worker pid=507) INFO 12-29 12:48:25 [parallel_state.py:1981] world_size=8 rank=6 local_rank=6 distributed_init_method=file:///tmp/vllm_dist_719af97b72a64caaa6ed2634fb2ffa83 backend=hccl
(Worker pid=508) INFO 12-29 12:48:26 [parallel_state.py:1981] world_size=8 rank=5 local_rank=5 distributed_init_method=file:///tmp/vllm_dist_719af97b72a64caaa6ed2634fb2ffa83 backend=hccl
(Worker pid=509) INFO 12-29 12:48:26 [parallel_state.py:1981] world_size=8 rank=7 local_rank=7 distributed_init_method=file:///tmp/vllm_dist_719af97b72a64caaa6ed2634fb2ffa83 backend=hccl
(Worker pid=503) INFO 12-29 12:48:26 [parallel_state.py:1981] world_size=8 rank=0 local_rank=0 distributed_init_method=file:///tmp/vllm_dist_719af97b72a64caaa6ed2634fb2ffa83 backend=hccl
[rank6]:[W1229 12:48:26.157833936 NPUCachingAllocator.cpp:193] Warning: The current CANN and Soc versions require processing for 32 padding size, with memory allocation. (function operator())
[rank7]:[W1229 12:48:26.167600767 NPUCachingAllocator.cpp:193] Warning: The current CANN and Soc versions require processing for 32 padding size, with memory allocation. (function operator())
[rank4]:[W1229 12:48:26.167691228 NPUCachingAllocator.cpp:193] Warning: The current CANN and Soc versions require processing for 32 padding size, with memory allocation. (function operator())
[rank2]:[W1229 12:48:26.168096433 NPUCachingAllocator.cpp:193] Warning: The current CANN and Soc versions require processing for 32 padding size, with memory allocation. (function operator())
[rank1]:[W1229 12:48:26.168129964 NPUCachingAllocator.cpp:193] Warning: The current CANN and Soc versions require processing for 32 padding size, with memory allocation. (function operator())
[rank3]:[W1229 12:48:26.168296296 NPUCachingAllocator.cpp:193] Warning: The current CANN and Soc versions require processing for 32 padding size, with memory allocation. (function operator())
[rank5]:[W1229 12:48:26.168952304 NPUCachingAllocator.cpp:193] Warning: The current CANN and Soc versions require processing for 32 padding size, with memory allocation. (function operator())
[rank0]:[W1229 12:48:26.169139116 NPUCachingAllocator.cpp:193] Warning: The current CANN and Soc versions require processing for 32 padding size, with memory allocation. (function operator())
(Worker pid=503) INFO 12-29 12:48:27 [parallel_state.py:2461] rank 0 in world size 8 is assigned as DP rank 0, PP rank 0, PCP rank 0, TP rank 0, ETP rank 0, EP rank 0, EPLB rank N/A
(Worker pid=503) INFO 12-29 12:48:27 [worker.py:760] Static kernel compilation is disabled. SuperKernel is disabled.
(Worker pid=503) INFO 12-29 12:48:27 [utils.py:152] Wrapping torch.cuda with torch.npu.
INFO 12-29 12:48:27 [queue.py:78] [vllm-ascend] [observability] - [runtime_guard] action worker started name=runtime-guard-actions maxsize=64
INFO 12-29 12:48:27 [queue.py:78] [vllm-ascend] [observability] - [runtime_guard] action worker started name=runtime-guard-actions maxsize=64
INFO 12-29 12:48:27 [bus_worker.py:109] [vllm-ascend] [observability] - [runtime_guard] bus worker started name=runtime-guard-bus
INFO 12-29 12:48:27 [bus_worker.py:109] [vllm-ascend] [observability] - [runtime_guard] bus worker started name=runtime-guard-bus
INFO 12-29 12:48:27 [queue.py:78] [vllm-ascend] [observability] - [runtime_guard] action worker started name=runtime-guard-actions maxsize=64
INFO 12-29 12:48:27 [bus_worker.py:109] [vllm-ascend] [observability] - [runtime_guard] bus worker started name=runtime-guard-bus
INFO 12-29 12:48:27 [queue.py:78] [vllm-ascend] [observability] - [runtime_guard] action worker started name=runtime-guard-actions maxsize=64
INFO 12-29 12:48:27 [bus_worker.py:109] [vllm-ascend] [observability] - [runtime_guard] bus worker started name=runtime-guard-bus
INFO 12-29 12:48:27 [queue.py:78] [vllm-ascend] [observability] - [runtime_guard] action worker started name=runtime-guard-actions maxsize=64
INFO 12-29 12:48:27 [bus_worker.py:109] [vllm-ascend] [observability] - [runtime_guard] bus worker started name=runtime-guard-bus
INFO 12-29 12:48:27 [queue.py:78] [vllm-ascend] [observability] - [runtime_guard] action worker started name=runtime-guard-actions maxsize=64
INFO 12-29 12:48:27 [bus_worker.py:109] [vllm-ascend] [observability] - [runtime_guard] bus worker started name=runtime-guard-bus
INFO 12-29 12:48:27 [config.py:722] [vllm-ascend] [observability] - [runtime_config] worker leader persisted path=/workspace/runtime/config/runtime_config.json explicit_path=False (overwrote)
INFO 12-29 12:48:27 [queue.py:78] [vllm-ascend] [observability] - [runtime_guard] action worker started name=runtime-guard-actions maxsize=64
INFO 12-29 12:48:27 [bus_worker.py:109] [vllm-ascend] [observability] - [runtime_guard] bus worker started name=runtime-guard-bus
INFO 12-29 12:48:27 [queue.py:78] [vllm-ascend] [observability] - [runtime_guard] action worker started name=runtime-guard-actions maxsize=64
INFO 12-29 12:48:27 [bus_worker.py:109] [vllm-ascend] [observability] - [runtime_guard] bus worker started name=runtime-guard-bus
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:28 [model_runner.py:421] Loading model from scratch...
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:31 [modelslim_config.py:490] Using the vLLM Ascend modelslim Quantization now!
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:31 [expert_map_manager.py:250] [EP Rank 0/8] Expert parallelism is enabled. Expert placement strategy: linear. Local/global number of experts: 48/384. Experts local to global index map: 0->0, 1->1, 2->2, 3->3, 4->4, 5->5, 6->6, 7->7, 8->8, 9->9, 10->10, 11->11, 12->12, 13->13, 14->14, 15->15, 16->16, 17->17, 18->18, 19->19, 20->20, 21->21, 22->22, 23->23, 24->24, 25->25, 26->26, 27->27, 28->28, 29->29, 30->30, 31->31, 32->32, 33->33, 34->34, 35->35, 36->36, 37->37, 38->38, 39->39, 40->40, 41->41, 42->42, 43->43, 44->44, 45->45, 46->46, 47->47.
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:34 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.0.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:34 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.1.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:34 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.2.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:34 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.3.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:34 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.4.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:34 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.5.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:34 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.6.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:34 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.7.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:34 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.8.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:34 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.9.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:34 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.10.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:34 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.11.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:34 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.12.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:34 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.13.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:34 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.14.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:34 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.15.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:34 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.16.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.17.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.18.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.19.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.20.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.21.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.22.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.23.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.24.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.25.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.26.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.27.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.28.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.29.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.30.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.31.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.32.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.33.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:35 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.34.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:36 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.35.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:36 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.36.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:36 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.37.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:36 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.38.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:36 [mmrs.py:61] Layer MMRS enabled for language_model.model.layers.39.self_attn.wo_b
(Worker_TP1_EP1 pid=504) INFO 12-29 12:48:37 [embedding.py:281] Engram table offloaded to registered host memory: 48000347 rows x 256, 12.87 GiB per rank
(Worker_TP6_EP6 pid=507) INFO 12-29 12:48:37 [embedding.py:281] Engram table offloaded to registered host memory: 48001195 rows x 256, 12.87 GiB per rank
(Worker_TP7_EP7 pid=509) INFO 12-29 12:48:37 [embedding.py:281] Engram table offloaded to registered host memory: 48001319 rows x 256, 12.87 GiB per rank
(Worker_TP3_EP3 pid=506) INFO 12-29 12:48:38 [embedding.py:281] Engram table offloaded to registered host memory: 48000671 rows x 256, 12.87 GiB per rank
(Worker_TP5_EP5 pid=508) INFO 12-29 12:48:38 [embedding.py:281] Engram table offloaded to registered host memory: 48001041 rows x 256, 12.87 GiB per rank
(Worker_TP2_EP2 pid=505) INFO 12-29 12:48:38 [embedding.py:281] Engram table offloaded to registered host memory: 48000505 rows x 256, 12.87 GiB per rank
(Worker_TP4_EP4 pid=510) INFO 12-29 12:48:38 [embedding.py:281] Engram table offloaded to registered host memory: 48000873 rows x 256, 12.87 GiB per rank
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:38 [embedding.py:281] Engram table offloaded to registered host memory: 48000217 rows x 256, 12.87 GiB per rank
(Worker_TP7_EP7 pid=509) INFO 12-29 12:48:39 [embedding.py:281] Engram table offloaded to registered host memory: 48002645 rows x 256, 12.88 GiB per rank
(Worker_TP6_EP6 pid=507) INFO 12-29 12:48:39 [embedding.py:281] Engram table offloaded to registered host memory: 48002473 rows x 256, 12.88 GiB per rank
[transformers] You are using a model of type `deepseek_v41` to instantiate a model of type ``. This may be expected if you are loading a checkpoint that shares a subset of the architecture (e.g., loading a `sam2_video` checkpoint into `Sam2Model`), but is otherwise not supported and can yield errors. Please verify that the checkpoint is compatible with the model you are instantiating.
[transformers] You are using a model of type `deepseek_v41` to instantiate a model of type ``. This may be expected if you are loading a checkpoint that shares a subset of the architecture (e.g., loading a `sam2_video` checkpoint into `Sam2Model`), but is otherwise not supported and can yield errors. Please verify that the checkpoint is compatible with the model you are instantiating.
(Worker_TP5_EP5 pid=508) INFO 12-29 12:48:39 [embedding.py:281] Engram table offloaded to registered host memory: 48002349 rows x 256, 12.88 GiB per rank
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:39 [embedding.py:281] Engram table offloaded to registered host memory: 48001463 rows x 256, 12.87 GiB per rank
[transformers] You are using a model of type `deepseek_v41` to instantiate a model of type ``. This may be expected if you are loading a checkpoint that shares a subset of the architecture (e.g., loading a `sam2_video` checkpoint into `Sam2Model`), but is otherwise not supported and can yield errors. Please verify that the checkpoint is compatible with the model you are instantiating.
[transformers] You are using a model of type `deepseek_v41` to instantiate a model of type ``. This may be expected if you are loading a checkpoint that shares a subset of the architecture (e.g., loading a `sam2_video` checkpoint into `Sam2Model`), but is otherwise not supported and can yield errors. Please verify that the checkpoint is compatible with the model you are instantiating.
(Worker_TP1_EP1 pid=504) INFO 12-29 12:48:40 [embedding.py:281] Engram table offloaded to registered host memory: 48001591 rows x 256, 12.88 GiB per rank
[transformers] You are using a model of type `deepseek_v41` to instantiate a model of type ``. This may be expected if you are loading a checkpoint that shares a subset of the architecture (e.g., loading a `sam2_video` checkpoint into `Sam2Model`), but is otherwise not supported and can yield errors. Please verify that the checkpoint is compatible with the model you are instantiating.
(Worker_TP2_EP2 pid=505) INFO 12-29 12:48:40 [embedding.py:281] Engram table offloaded to registered host memory: 48001903 rows x 256, 12.88 GiB per rank
(Worker_TP3_EP3 pid=506) INFO 12-29 12:48:40 [embedding.py:281] Engram table offloaded to registered host memory: 48002059 rows x 256, 12.88 GiB per rank
(Worker_TP4_EP4 pid=510) INFO 12-29 12:48:40 [embedding.py:281] Engram table offloaded to registered host memory: 48002199 rows x 256, 12.88 GiB per rank
[transformers] You are using a model of type `deepseek_v41` to instantiate a model of type ``. This may be expected if you are loading a checkpoint that shares a subset of the architecture (e.g., loading a `sam2_video` checkpoint into `Sam2Model`), but is otherwise not supported and can yield errors. Please verify that the checkpoint is compatible with the model you are instantiating.
[transformers] You are using a model of type `deepseek_v41` to instantiate a model of type ``. This may be expected if you are loading a checkpoint that shares a subset of the architecture (e.g., loading a `sam2_video` checkpoint into `Sam2Model`), but is otherwise not supported and can yield errors. Please verify that the checkpoint is compatible with the model you are instantiating.
[transformers] You are using a model of type `deepseek_v41` to instantiate a model of type ``. This may be expected if you are loading a checkpoint that shares a subset of the architecture (e.g., loading a `sam2_video` checkpoint into `Sam2Model`), but is otherwise not supported and can yield errors. Please verify that the checkpoint is compatible with the model you are instantiating.
(Worker_TP7_EP7 pid=509) INFO 12-29 12:48:41 [engram.py:417] Built engram token map (129280 -> 99092 ids) for layers (1, 14)
(Worker_TP7_EP7 pid=509) INFO 12-29 12:48:41 [compilation.py:1298] Using OOT custom backend for compilation.
(Worker_TP6_EP6 pid=507) INFO 12-29 12:48:41 [engram.py:417] Built engram token map (129280 -> 99092 ids) for layers (1, 14)
(Worker_TP6_EP6 pid=507) INFO 12-29 12:48:42 [compilation.py:1298] Using OOT custom backend for compilation.
(Worker_TP5_EP5 pid=508) INFO 12-29 12:48:42 [engram.py:417] Built engram token map (129280 -> 99092 ids) for layers (1, 14)
(Worker_TP5_EP5 pid=508) INFO 12-29 12:48:42 [compilation.py:1298] Using OOT custom backend for compilation.
(Worker_TP1_EP1 pid=504) INFO 12-29 12:48:42 [engram.py:417] Built engram token map (129280 -> 99092 ids) for layers (1, 14)
(Worker_TP1_EP1 pid=504) INFO 12-29 12:48:42 [compilation.py:1298] Using OOT custom backend for compilation.
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:42 [engram.py:417] Built engram token map (129280 -> 99092 ids) for layers (1, 14)
(Worker_TP0_EP0 pid=503) WARNING 12-29 12:48:42 [decoder_replay_layers.py:259] Ascend decoder bounded replay is disabled: SP, DCP and microbatching need a separate replay layout.
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:42 [compilation.py:1298] Using OOT custom backend for compilation.
(Worker_TP0_EP0 pid=503) INFO 12-29 12:48:43 [base_loader.py:149] Initializing model took 14.782897 seconds
(Worker_TP2_EP2 pid=505) INFO 12-29 12:48:43 [engram.py:417] Built engram token map (129280 -> 99092 ids) for layers (1, 14)
(Worker_TP2_EP2 pid=505) INFO 12-29 12:48:43 [compilation.py:1298] Using OOT custom backend for compilation.
(Worker_TP4_EP4 pid=510) INFO 12-29 12:48:43 [engram.py:417] Built engram token map (129280 -> 99092 ids) for layers (1, 14)
(Worker_TP3_EP3 pid=506) INFO 12-29 12:48:43 [engram.py:417] Built engram token map (129280 -> 99092 ids) for layers (1, 14)
(Worker_TP4_EP4 pid=510) INFO 12-29 12:48:43 [compilation.py:1298] Using OOT custom backend for compilation.
(Worker_TP3_EP3 pid=506) INFO 12-29 12:48:43 [compilation.py:1298] Using OOT custom backend for compilation.
Multi-thread loading shards:   0% Completed | 0/83 [00:00<?, ?it/s]
Multi-thread loading shards:   1% Completed | 1/83 [00:05<07:48,  5.71s/it]
Multi-thread loading shards:   2% Completed | 2/83 [00:07<04:18,  3.19s/it]
Multi-thread loading shards:   4% Completed | 3/83 [00:16<08:06,  6.08s/it]
Multi-thread loading shards:   5% Completed | 4/83 [00:18<05:41,  4.33s/it]
Multi-thread loading shards:   6% Completed | 5/83 [00:25<06:44,  5.19s/it]
Multi-thread loading shards:   7% Completed | 6/83 [00:26<05:03,  3.94s/it]
Multi-thread loading shards:   8% Completed | 7/83 [00:28<04:01,  3.18s/it]
Multi-thread loading shards:  10% Completed | 8/83 [00:29<03:16,  2.63s/it]
Multi-thread loading shards:  11% Completed | 9/83 [00:31<02:55,  2.37s/it]
Multi-thread loading shards:  12% Completed | 10/83 [00:32<02:22,  1.95s/it]
Multi-thread loading shards:  13% Completed | 11/83 [00:33<01:55,  1.60s/it]
Multi-thread loading shards:  14% Completed | 12/83 [00:34<01:53,  1.59s/it]
Multi-thread loading shards:  16% Completed | 13/83 [00:35<01:38,  1.41s/it]
Multi-thread loading shards:  17% Completed | 14/83 [00:37<01:41,  1.47s/it]
Multi-thread loading shards:  18% Completed | 15/83 [00:38<01:30,  1.33s/it]
Multi-thread loading shards:  19% Completed | 16/83 [00:39<01:34,  1.41s/it]
Multi-thread loading shards:  20% Completed | 17/83 [00:41<01:37,  1.48s/it]
Multi-thread loading shards:  22% Completed | 18/83 [00:41<01:13,  1.13s/it]
Multi-thread loading shards:  23% Completed | 19/83 [00:42<01:05,  1.03s/it]
Multi-thread loading shards:  25% Completed | 21/83 [00:43<00:47,  1.32it/s]
Multi-thread loading shards:  27% Completed | 22/83 [00:43<00:39,  1.53it/s]
Multi-thread loading shards:  28% Completed | 23/83 [00:44<00:32,  1.82it/s]
Multi-thread loading shards:  29% Completed | 24/83 [00:44<00:26,  2.27it/s]
Multi-thread loading shards:  30% Completed | 25/83 [00:45<00:32,  1.81it/s]
Multi-thread loading shards:  31% Completed | 26/83 [00:46<00:36,  1.56it/s]
Multi-thread loading shards:  33% Completed | 27/83 [00:46<00:38,  1.44it/s]
Multi-thread loading shards:  34% Completed | 28/83 [00:47<00:40,  1.35it/s]
Multi-thread loading shards:  35% Completed | 29/83 [00:48<00:41,  1.30it/s]
Multi-thread loading shards:  36% Completed | 30/83 [00:49<00:42,  1.25it/s]
Multi-thread loading shards:  37% Completed | 31/83 [00:50<00:42,  1.23it/s]
Multi-thread loading shards:  39% Completed | 32/83 [00:51<00:42,  1.21it/s]
Multi-thread loading shards:  40% Completed | 33/83 [00:52<00:42,  1.19it/s]
Multi-thread loading shards:  41% Completed | 34/83 [00:52<00:41,  1.19it/s]
Multi-thread loading shards:  42% Completed | 35/83 [00:53<00:40,  1.18it/s]
Multi-thread loading shards:  43% Completed | 36/83 [00:54<00:39,  1.18it/s]
Multi-thread loading shards:  45% Completed | 37/83 [00:55<00:39,  1.18it/s]
Multi-thread loading shards:  46% Completed | 38/83 [00:55<00:29,  1.54it/s]
Multi-thread loading shards:  47% Completed | 39/83 [00:56<00:31,  1.40it/s]
Multi-thread loading shards:  48% Completed | 40/83 [00:57<00:32,  1.32it/s]
Multi-thread loading shards:  49% Completed | 41/83 [00:57<00:26,  1.60it/s]
Multi-thread loading shards:  51% Completed | 42/83 [00:58<00:28,  1.42it/s]
Multi-thread loading shards:  52% Completed | 43/83 [00:58<00:21,  1.82it/s]
Multi-thread loading shards:  53% Completed | 44/83 [00:58<00:16,  2.36it/s]
Multi-thread loading shards:  54% Completed | 45/83 [00:59<00:21,  1.80it/s]
Multi-thread loading shards:  55% Completed | 46/83 [01:00<00:23,  1.56it/s]
Multi-thread loading shards:  57% Completed | 47/83 [01:01<00:25,  1.41it/s]
Multi-thread loading shards:  58% Completed | 48/83 [01:02<00:26,  1.32it/s]
Multi-thread loading shards:  59% Completed | 49/83 [01:03<00:27,  1.26it/s]
Multi-thread loading shards:  60% Completed | 50/83 [01:04<00:27,  1.20it/s]
Multi-thread loading shards:  61% Completed | 51/83 [01:04<00:27,  1.18it/s]
(Worker_TP6_EP6 pid=507) INFO 12-29 12:49:49 [embedding.py:673] Engram rows [288003654, 336004849) loaded from quant_model_weights-engram-1.safetensors
Multi-thread loading shards:  63% Completed | 52/83 [01:05<00:26,  1.16it/s]
(Worker_TP7_EP7 pid=509) INFO 12-29 12:49:49 [embedding.py:673] Engram rows [336004849, 384006168) loaded from quant_model_weights-engram-1.safetensors
Multi-thread loading shards:  64% Completed | 53/83 [01:06<00:26,  1.14it/s]
Multi-thread loading shards:  65% Completed | 54/83 [01:07<00:25,  1.14it/s]
Multi-thread loading shards:  66% Completed | 55/83 [01:07<00:18,  1.50it/s]
(Worker_TP6_EP6 pid=507) INFO 12-29 12:49:52 [embedding.py:673] Engram rows [288011564, 336014037) loaded from quant_model_weights-engram-14.safetensors
(Worker_TP7_EP7 pid=509) INFO 12-29 12:49:52 [embedding.py:673] Engram rows [336014037, 384016682) loaded from quant_model_weights-engram-14.safetensors
Multi-thread loading shards:  67% Completed | 56/83 [01:08<00:19,  1.36it/s]
Multi-thread loading shards:  69% Completed | 57/83 [01:09<00:20,  1.28it/s]
Multi-thread loading shards:  70% Completed | 58/83 [01:09<00:15,  1.65it/s]
Multi-thread loading shards:  71% Completed | 59/83 [01:10<00:16,  1.46it/s]
Multi-thread loading shards:  72% Completed | 60/83 [01:10<00:11,  1.94it/s]
Multi-thread loading shards:  73% Completed | 61/83 [01:11<00:13,  1.61it/s]
(Worker_TP4_EP4 pid=510) INFO 12-29 12:49:56 [embedding.py:673] Engram rows [192001740, 240002613) loaded from quant_model_weights-engram-1.safetensors
Multi-thread loading shards:  75% Completed | 62/83 [01:12<00:14,  1.46it/s]
(Worker_TP2_EP2 pid=505) INFO 12-29 12:49:56 [embedding.py:673] Engram rows [96000564, 144001069) loaded from quant_model_weights-engram-1.safetensors
Multi-thread loading shards:  76% Completed | 63/83 [01:13<00:14,  1.35it/s]
(Worker_TP5_EP5 pid=508) INFO 12-29 12:49:57 [embedding.py:673] Engram rows [240002613, 288003654) loaded from quant_model_weights-engram-1.safetensors
(Worker_TP1_EP1 pid=504) INFO 12-29 12:49:57 [embedding.py:673] Engram rows [48000217, 96000564) loaded from quant_model_weights-engram-1.safetensors
Multi-thread loading shards:  77% Completed | 64/83 [01:14<00:14,  1.27it/s]
Multi-thread loading shards:  78% Completed | 65/83 [01:14<00:10,  1.64it/s]
(Worker_TP4_EP4 pid=510) INFO 12-29 12:49:58 [embedding.py:673] Engram rows [192007016, 240009215) loaded from quant_model_weights-engram-14.safetensors
Multi-thread loading shards:  80% Completed | 66/83 [01:15<00:11,  1.45it/s]
(Worker_TP2_EP2 pid=505) INFO 12-29 12:49:59 [embedding.py:673] Engram rows [96003054, 144004957) loaded from quant_model_weights-engram-14.safetensors
(Worker_TP5_EP5 pid=508) INFO 12-29 12:50:00 [embedding.py:673] Engram rows [240009215, 288011564) loaded from quant_model_weights-engram-14.safetensors
(Worker_TP1_EP1 pid=504) INFO 12-29 12:50:00 [embedding.py:673] Engram rows [48001463, 96003054) loaded from quant_model_weights-engram-14.safetensors
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:01 [embedding.py:673] Engram rows [0, 48000217) loaded from quant_model_weights-engram-1.safetensors
Multi-thread loading shards:  81% Completed | 67/83 [01:17<00:20,  1.26s/it]
(Worker_TP3_EP3 pid=506) INFO 12-29 12:50:02 [embedding.py:673] Engram rows [144001069, 192001740) loaded from quant_model_weights-engram-1.safetensors
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:04 [embedding.py:673] Engram rows [0, 48001463) loaded from quant_model_weights-engram-14.safetensors
Multi-thread loading shards:  82% Completed | 68/83 [01:21<00:27,  1.80s/it]
(Worker_TP3_EP3 pid=506) INFO 12-29 12:50:05 [embedding.py:673] Engram rows [144004957, 192007016) loaded from quant_model_weights-engram-14.safetensors
Multi-thread loading shards:  83% Completed | 69/83 [01:21<00:21,  1.53s/it]
Multi-thread loading shards:  84% Completed | 70/83 [01:22<00:17,  1.33s/it]
Multi-thread loading shards:  86% Completed | 71/83 [01:23<00:14,  1.20s/it]
Multi-thread loading shards:  87% Completed | 72/83 [01:24<00:12,  1.10s/it]
Multi-thread loading shards:  88% Completed | 73/83 [01:25<00:10,  1.04s/it]
Multi-thread loading shards:  89% Completed | 74/83 [01:26<00:08,  1.01it/s]
Multi-thread loading shards:  90% Completed | 75/83 [01:27<00:07,  1.03it/s]
Multi-thread loading shards:  92% Completed | 76/83 [01:28<00:06,  1.05it/s]
Multi-thread loading shards:  93% Completed | 77/83 [01:29<00:05,  1.07it/s]
Multi-thread loading shards:  94% Completed | 78/83 [01:29<00:04,  1.08it/s]
Multi-thread loading shards:  95% Completed | 79/83 [01:30<00:03,  1.09it/s]
Multi-thread loading shards:  96% Completed | 80/83 [01:31<00:02,  1.10it/s]
Multi-thread loading shards:  98% Completed | 81/83 [01:32<00:01,  1.12it/s]
(Worker_TP4_EP4 pid=510) INFO 12-29 12:50:17 [eagle3_utils.py:30] Using Eagle3 auxiliary layers from config: (37, 38, 39)
(Worker_TP4_EP4 pid=510) INFO 12-29 12:50:17 [kernel.py:601] Final IR op priority after setting platform defaults: IrOpPriorityConfig(rms_norm=['native'], fused_add_rms_norm=['native'], gelu_and_mul_sparse=['native'], rotary_embedding=['native'], rotary_embedding_query_only=['native'])
(Worker_TP4_EP4 pid=510) INFO 12-29 12:50:17 [platform.py:1404] The timeout interval of the HCCL operator is 1836s. Timeout in seconds for execute_model RPC calls in multiprocessing must be greater than 1836s, Set VLLM_EXECUTE_MODEL_TIMEOUT_SECONDS=3000
INFO 12-29 12:50:17 [config.py:642] [vllm-ascend] [observability] - [runtime_config] bootstrap defaults (+ overlay) path=/workspace/runtime/config/runtime_config.json will_persist=False (overwrites existing file when persisting)
INFO 12-29 12:50:17 [config.py:549] [vllm-ascend] [observability] - [runtime_config] path=/workspace/runtime/config/runtime_config.json explicit_path=False report_dir=/workspace/runtime/report hot_reload=False persisted=False
Multi-thread loading shards:  99% Completed | 82/83 [01:33<00:00,  1.12it/s]
(Worker_TP4_EP4 pid=510) INFO 12-29 12:50:17 [platform.py:2171] Set PYTORCH_NPU_ALLOC_CONF=expandable_segments:True
Multi-thread loading shards: 100% Completed | 83/83 [01:34<00:00,  1.11it/s]
Multi-thread loading shards: 100% Completed | 83/83 [01:34<00:00,  1.14s/it]

(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:18 [default_loader.py:572] Loading weights took 94.60 seconds
(Worker_TP2_EP2 pid=505) INFO 12-29 12:50:19 [eagle3_utils.py:30] Using Eagle3 auxiliary layers from config: (37, 38, 39)
(Worker_TP2_EP2 pid=505) INFO 12-29 12:50:19 [kernel.py:601] Final IR op priority after setting platform defaults: IrOpPriorityConfig(rms_norm=['native'], fused_add_rms_norm=['native'], gelu_and_mul_sparse=['native'], rotary_embedding=['native'], rotary_embedding_query_only=['native'])
(Worker_TP2_EP2 pid=505) INFO 12-29 12:50:19 [platform.py:1404] The timeout interval of the HCCL operator is 1836s. Timeout in seconds for execute_model RPC calls in multiprocessing must be greater than 1836s, Set VLLM_EXECUTE_MODEL_TIMEOUT_SECONDS=3000
INFO 12-29 12:50:19 [config.py:642] [vllm-ascend] [observability] - [runtime_config] bootstrap defaults (+ overlay) path=/workspace/runtime/config/runtime_config.json will_persist=False (overwrites existing file when persisting)
INFO 12-29 12:50:19 [config.py:549] [vllm-ascend] [observability] - [runtime_config] path=/workspace/runtime/config/runtime_config.json explicit_path=False report_dir=/workspace/runtime/report hot_reload=False persisted=False
(Worker_TP1_EP1 pid=504) INFO 12-29 12:50:19 [eagle3_utils.py:30] Using Eagle3 auxiliary layers from config: (37, 38, 39)
(Worker_TP1_EP1 pid=504) INFO 12-29 12:50:19 [kernel.py:601] Final IR op priority after setting platform defaults: IrOpPriorityConfig(rms_norm=['native'], fused_add_rms_norm=['native'], gelu_and_mul_sparse=['native'], rotary_embedding=['native'], rotary_embedding_query_only=['native'])
(Worker_TP1_EP1 pid=504) INFO 12-29 12:50:19 [platform.py:1404] The timeout interval of the HCCL operator is 1836s. Timeout in seconds for execute_model RPC calls in multiprocessing must be greater than 1836s, Set VLLM_EXECUTE_MODEL_TIMEOUT_SECONDS=3000
INFO 12-29 12:50:19 [config.py:642] [vllm-ascend] [observability] - [runtime_config] bootstrap defaults (+ overlay) path=/workspace/runtime/config/runtime_config.json will_persist=False (overwrites existing file when persisting)
INFO 12-29 12:50:19 [config.py:549] [vllm-ascend] [observability] - [runtime_config] path=/workspace/runtime/config/runtime_config.json explicit_path=False report_dir=/workspace/runtime/report hot_reload=False persisted=False
(Worker_TP5_EP5 pid=508) INFO 12-29 12:50:19 [eagle3_utils.py:30] Using Eagle3 auxiliary layers from config: (37, 38, 39)
(Worker_TP5_EP5 pid=508) INFO 12-29 12:50:19 [kernel.py:601] Final IR op priority after setting platform defaults: IrOpPriorityConfig(rms_norm=['native'], fused_add_rms_norm=['native'], gelu_and_mul_sparse=['native'], rotary_embedding=['native'], rotary_embedding_query_only=['native'])
(Worker_TP5_EP5 pid=508) INFO 12-29 12:50:19 [platform.py:1404] The timeout interval of the HCCL operator is 1836s. Timeout in seconds for execute_model RPC calls in multiprocessing must be greater than 1836s, Set VLLM_EXECUTE_MODEL_TIMEOUT_SECONDS=3000
INFO 12-29 12:50:19 [config.py:642] [vllm-ascend] [observability] - [runtime_config] bootstrap defaults (+ overlay) path=/workspace/runtime/config/runtime_config.json will_persist=False (overwrites existing file when persisting)
INFO 12-29 12:50:19 [config.py:549] [vllm-ascend] [observability] - [runtime_config] path=/workspace/runtime/config/runtime_config.json explicit_path=False report_dir=/workspace/runtime/report hot_reload=False persisted=False
(Worker_TP1_EP1 pid=504) INFO 12-29 12:50:19 [platform.py:2171] Set PYTORCH_NPU_ALLOC_CONF=expandable_segments:True
(Worker_TP2_EP2 pid=505) INFO 12-29 12:50:19 [platform.py:2171] Set PYTORCH_NPU_ALLOC_CONF=expandable_segments:True
(Worker_TP5_EP5 pid=508) INFO 12-29 12:50:19 [platform.py:2171] Set PYTORCH_NPU_ALLOC_CONF=expandable_segments:True
(Worker_TP4_EP4 pid=510) INFO 12-29 12:50:20 [compilation.py:1298] Using OOT custom backend for compilation.
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:21 [shared_experts.py:826] [fused_moe/layer] Shared expert split computation validation passed. Integrated and split-path results are consistent.
(Worker_TP6_EP6 pid=507) INFO 12-29 12:50:21 [eagle3_utils.py:30] Using Eagle3 auxiliary layers from config: (37, 38, 39)
(Worker_TP6_EP6 pid=507) INFO 12-29 12:50:21 [kernel.py:601] Final IR op priority after setting platform defaults: IrOpPriorityConfig(rms_norm=['native'], fused_add_rms_norm=['native'], gelu_and_mul_sparse=['native'], rotary_embedding=['native'], rotary_embedding_query_only=['native'])
(Worker_TP6_EP6 pid=507) INFO 12-29 12:50:21 [platform.py:1404] The timeout interval of the HCCL operator is 1836s. Timeout in seconds for execute_model RPC calls in multiprocessing must be greater than 1836s, Set VLLM_EXECUTE_MODEL_TIMEOUT_SECONDS=3000
INFO 12-29 12:50:21 [config.py:642] [vllm-ascend] [observability] - [runtime_config] bootstrap defaults (+ overlay) path=/workspace/runtime/config/runtime_config.json will_persist=False (overwrites existing file when persisting)
INFO 12-29 12:50:21 [config.py:549] [vllm-ascend] [observability] - [runtime_config] path=/workspace/runtime/config/runtime_config.json explicit_path=False report_dir=/workspace/runtime/report hot_reload=False persisted=False
(Worker_TP7_EP7 pid=509) INFO 12-29 12:50:22 [eagle3_utils.py:30] Using Eagle3 auxiliary layers from config: (37, 38, 39)
(Worker_TP7_EP7 pid=509) INFO 12-29 12:50:22 [kernel.py:601] Final IR op priority after setting platform defaults: IrOpPriorityConfig(rms_norm=['native'], fused_add_rms_norm=['native'], gelu_and_mul_sparse=['native'], rotary_embedding=['native'], rotary_embedding_query_only=['native'])
(Worker_TP7_EP7 pid=509) INFO 12-29 12:50:22 [platform.py:1404] The timeout interval of the HCCL operator is 1836s. Timeout in seconds for execute_model RPC calls in multiprocessing must be greater than 1836s, Set VLLM_EXECUTE_MODEL_TIMEOUT_SECONDS=3000
INFO 12-29 12:50:22 [config.py:642] [vllm-ascend] [observability] - [runtime_config] bootstrap defaults (+ overlay) path=/workspace/runtime/config/runtime_config.json will_persist=False (overwrites existing file when persisting)
INFO 12-29 12:50:22 [config.py:549] [vllm-ascend] [observability] - [runtime_config] path=/workspace/runtime/config/runtime_config.json explicit_path=False report_dir=/workspace/runtime/report hot_reload=False persisted=False
(Worker_TP6_EP6 pid=507) INFO 12-29 12:50:22 [platform.py:2171] Set PYTORCH_NPU_ALLOC_CONF=expandable_segments:True
(Worker_TP1_EP1 pid=504) INFO 12-29 12:50:22 [compilation.py:1298] Using OOT custom backend for compilation.
(Worker_TP2_EP2 pid=505) INFO 12-29 12:50:22 [compilation.py:1298] Using OOT custom backend for compilation.
(Worker_TP5_EP5 pid=508) INFO 12-29 12:50:22 [compilation.py:1298] Using OOT custom backend for compilation.
(Worker_TP7_EP7 pid=509) INFO 12-29 12:50:22 [platform.py:2171] Set PYTORCH_NPU_ALLOC_CONF=expandable_segments:True
(Worker_TP6_EP6 pid=507) INFO 12-29 12:50:24 [compilation.py:1298] Using OOT custom backend for compilation.
(Worker_TP3_EP3 pid=506) INFO 12-29 12:50:25 [eagle3_utils.py:30] Using Eagle3 auxiliary layers from config: (37, 38, 39)
(Worker_TP3_EP3 pid=506) INFO 12-29 12:50:25 [kernel.py:601] Final IR op priority after setting platform defaults: IrOpPriorityConfig(rms_norm=['native'], fused_add_rms_norm=['native'], gelu_and_mul_sparse=['native'], rotary_embedding=['native'], rotary_embedding_query_only=['native'])
(Worker_TP3_EP3 pid=506) INFO 12-29 12:50:25 [platform.py:1404] The timeout interval of the HCCL operator is 1836s. Timeout in seconds for execute_model RPC calls in multiprocessing must be greater than 1836s, Set VLLM_EXECUTE_MODEL_TIMEOUT_SECONDS=3000
INFO 12-29 12:50:25 [config.py:642] [vllm-ascend] [observability] - [runtime_config] bootstrap defaults (+ overlay) path=/workspace/runtime/config/runtime_config.json will_persist=False (overwrites existing file when persisting)
INFO 12-29 12:50:25 [config.py:549] [vllm-ascend] [observability] - [runtime_config] path=/workspace/runtime/config/runtime_config.json explicit_path=False report_dir=/workspace/runtime/report hot_reload=False persisted=False
(Worker_TP7_EP7 pid=509) INFO 12-29 12:50:25 [compilation.py:1298] Using OOT custom backend for compilation.
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:25 [utils.py:415] Backends selected for AscendDeepseekV41ForCausalLM (/s/modelscope/Eco-Tech/DeepSeek-V4.1-Flash-1214-w4a8/):
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:25 [utils.py:415]   layer     | count | backend                  | modules
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:25 [utils.py:415]   attention |    32 | TORCH_SDPA               | vision.blocks.[0-31].attn.attn
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:25 [utils.py:415]   attention |    40 | ASCEND_DSA_V41_SWA       | language_model.model.layers.[0-39].self_attn.dsa_attn.swa_cache_layer
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:25 [utils.py:415]   attention |    40 | ASCEND_DSA_SWA           | language_model.model.layers.[0-39].self_attn.dsa_attn.dsa_attn
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:25 [utils.py:415]   attention |     4 | ASCEND_DSA_V41_ATTENTION | language_model.model.layers.[2-20 (4)].self_attn.long_kv_cache
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:25 [utils.py:415]   attention |     3 | ASCEND_DSA_V41_STATE     | language_model.model.layers.[2, 8, 14].self_attn.compressor.state_cache
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:25 [utils.py:415]   attention |     4 | ASCEND_DSA_V41_INDEXER   | language_model.model.layers.[2-20 (4)].self_attn.indexer.k_cache
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:25 [utils.py:415]   linear    |   212 | unquantized [w=bfloat16] | language_model.model.embed_tokens, language_model.model.layers.[0-39].self_attn.{wq_a,wkv,wo_a,wo_b}, language_model.model.layers.[0-39].mlp.gate, language_model.model.layers.[1, 14].engram.wkv, language_model.model.layers.[2-36 (8)].self_attn.indexer.weights_proj, language_model.lm_head
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:25 [utils.py:415]   linear    |   128 | AscendLinearMethod       | language_model.model.layers.[0-39].self_attn.wq_b, language_model.model.layers.[0-39].mlp.shared_experts.{gate_up_proj,down_proj}, language_model.model.layers.[2-36 (8)].self_attn.indexer.wq_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:25 [utils.py:415]   moe       |    40 | AscendFusedMoEMethod     | language_model.model.layers.[0-39].mlp.experts.routed_experts
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:25 [eagle3_utils.py:30] Using Eagle3 auxiliary layers from config: (37, 38, 39)
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:25 [vllm.py:1604] Resolved Engram configuration: EngramConfig(cpu_offload=True, disk_offload=False, embedding_across_dp=False, dp_shared_memory=False, use_thp=False, peer_group_size=0, peer_group_transport='nvlink', peer_group_fetch='sync', peer_group_rdma_inflight=8, peer_group_thp_dir=None, peer_group_store=None)
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:25 [kernel.py:601] Final IR op priority after setting platform defaults: IrOpPriorityConfig(rms_norm=['native'], fused_add_rms_norm=['native'], gelu_and_mul_sparse=['native'], rotary_embedding=['native'], rotary_embedding_query_only=['native'])
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:25 [platform.py:1404] The timeout interval of the HCCL operator is 1836s. Timeout in seconds for execute_model RPC calls in multiprocessing must be greater than 1836s, Set VLLM_EXECUTE_MODEL_TIMEOUT_SECONDS=3000
INFO 12-29 12:50:25 [config.py:642] [vllm-ascend] [observability] - [runtime_config] bootstrap defaults (+ overlay) path=/workspace/runtime/config/runtime_config.json will_persist=False (overwrites existing file when persisting)
INFO 12-29 12:50:25 [config.py:549] [vllm-ascend] [observability] - [runtime_config] path=/workspace/runtime/config/runtime_config.json explicit_path=False report_dir=/workspace/runtime/report hot_reload=False persisted=False
(Worker_TP3_EP3 pid=506) INFO 12-29 12:50:25 [platform.py:2171] Set PYTORCH_NPU_ALLOC_CONF=expandable_segments:True
(Worker_TP0_EP0 pid=503) WARNING 12-29 12:50:26 [platform.py:1885] The torch.compile model compilation path and all compiler fusion passes in vLLM Ascend are deprecated and planned for removal in the next vLLM Ascend release. See RFC #21081 for the removal plan at https://github.com/vllm-project/vllm-ascend/issues/21081
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:26 [platform.py:2171] Set PYTORCH_NPU_ALLOC_CONF=expandable_segments:True
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:26 [compilation.py:446] Enabled custom fusions: norm_quant, act_quant
(Worker_TP3_EP3 pid=506) INFO 12-29 12:50:28 [compilation.py:1298] Using OOT custom backend for compilation.
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:29 [expert_map_manager.py:250] [EP Rank 0/8] Expert parallelism is enabled. Expert placement strategy: linear. Local/global number of experts: 16/128. Experts local to global index map: 0->0, 1->1, 2->2, 3->3, 4->4, 5->5, 6->6, 7->7, 8->8, 9->9, 10->10, 11->11, 12->12, 13->13, 14->14, 15->15.
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:29 [mmrs.py:61] Layer MMRS enabled for mtp.0.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:29 [mmrs.py:61] Layer MMRS enabled for mtp.1.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:29 [mmrs.py:61] Layer MMRS enabled for mtp.2.self_attn.wo_b
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:29 [compilation.py:1298] Using OOT custom backend for compilation.
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:29 [base_loader.py:149] Initializing model took 2.684827 seconds
Multi-thread loading shards:   0% Completed | 0/83 [00:00<?, ?it/s]
Multi-thread loading shards:   1% Completed | 1/83 [00:02<03:55,  2.87s/it]
Multi-thread loading shards:   2% Completed | 2/83 [00:04<02:34,  1.91s/it]
Multi-thread loading shards:   4% Completed | 3/83 [00:07<03:15,  2.44s/it]
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:37 [dspark.py:649] Ignoring vision-only router bias while loading the text-only DSpark drafter
Multi-thread loading shards:   5% Completed | 4/83 [00:08<02:47,  2.12s/it]
Multi-thread loading shards:   6% Completed | 5/83 [00:17<05:52,  4.52s/it]
(Worker_TP4_EP4 pid=510) INFO 12-29 12:50:47 [model_runner.py:461] Model loading took 40.8 GiB memory and 140.246577 seconds
(Worker_TP1_EP1 pid=504) INFO 12-29 12:50:49 [model_runner.py:461] Model loading took 40.8 GiB memory and 141.551103 seconds
(Worker_TP2_EP2 pid=505) INFO 12-29 12:50:52 [model_runner.py:461] Model loading took 40.8 GiB memory and 144.477864 seconds
(Worker_TP7_EP7 pid=509) INFO 12-29 12:50:52 [model_runner.py:461] Model loading took 40.8 GiB memory and 144.583478 seconds
(Worker_TP5_EP5 pid=508) INFO 12-29 12:50:52 [model_runner.py:461] Model loading took 40.8 GiB memory and 144.668411 seconds
Multi-thread loading shards:   7% Completed | 6/83 [00:23<06:23,  4.98s/it]
Multi-thread loading shards:   8% Completed | 7/83 [00:23<04:25,  3.50s/it]
Multi-thread loading shards:  11% Completed | 9/83 [00:24<02:16,  1.84s/it]
Multi-thread loading shards:  13% Completed | 11/83 [00:24<01:20,  1.11s/it]
Multi-thread loading shards:  16% Completed | 13/83 [00:24<00:50,  1.38it/s]
(Worker_TP6_EP6 pid=507) INFO 12-29 12:50:53 [model_runner.py:461] Model loading took 40.8 GiB memory and 146.114944 seconds
Multi-thread loading shards:  18% Completed | 15/83 [00:24<00:33,  2.02it/s]
Multi-thread loading shards:  20% Completed | 17/83 [00:24<00:23,  2.84it/s]
Multi-thread loading shards:  24% Completed | 20/83 [00:24<00:14,  4.36it/s]
Multi-thread loading shards:  27% Completed | 22/83 [00:24<00:11,  5.52it/s]
Multi-thread loading shards:  30% Completed | 25/83 [00:24<00:07,  7.62it/s]
Multi-thread loading shards:  33% Completed | 27/83 [00:25<00:06,  8.94it/s]
Multi-thread loading shards:  35% Completed | 29/83 [00:25<00:05, 10.28it/s]
Multi-thread loading shards:  37% Completed | 31/83 [00:25<00:04, 11.55it/s]
Multi-thread loading shards:  40% Completed | 33/83 [00:25<00:03, 12.71it/s]
Multi-thread loading shards:  42% Completed | 35/83 [00:25<00:03, 13.66it/s]
Multi-thread loading shards:  45% Completed | 37/83 [00:25<00:03, 14.56it/s]
Multi-thread loading shards:  47% Completed | 39/83 [00:25<00:02, 15.38it/s]
Multi-thread loading shards:  49% Completed | 41/83 [00:25<00:02, 16.07it/s]
Multi-thread loading shards:  52% Completed | 43/83 [00:25<00:02, 16.86it/s]
Multi-thread loading shards:  55% Completed | 46/83 [00:26<00:02, 18.07it/s]
Multi-thread loading shards:  58% Completed | 48/83 [00:26<00:01, 17.86it/s]
Multi-thread loading shards:  60% Completed | 50/83 [00:26<00:01, 17.52it/s]
Multi-thread loading shards:  63% Completed | 52/83 [00:26<00:01, 17.21it/s]
Multi-thread loading shards:  65% Completed | 54/83 [00:26<00:01, 17.09it/s]
Multi-thread loading shards:  67% Completed | 56/83 [00:26<00:01, 16.94it/s]
Multi-thread loading shards:  71% Completed | 59/83 [00:26<00:01, 17.94it/s]
Multi-thread loading shards:  75% Completed | 62/83 [00:27<00:01, 18.23it/s]
Multi-thread loading shards:  77% Completed | 64/83 [00:27<00:01, 17.74it/s]
Multi-thread loading shards:  80% Completed | 66/83 [00:27<00:00, 17.66it/s]
Multi-thread loading shards:  84% Completed | 70/83 [00:27<00:00, 22.07it/s]
Multi-thread loading shards:  88% Completed | 73/83 [00:27<00:00, 19.36it/s]
Multi-thread loading shards:  92% Completed | 76/83 [00:27<00:00, 17.20it/s]
Multi-thread loading shards:  94% Completed | 78/83 [00:27<00:00, 16.75it/s]
Multi-thread loading shards:  96% Completed | 80/83 [00:28<00:00, 16.53it/s]
Multi-thread loading shards:  99% Completed | 82/83 [00:28<00:00, 15.88it/s]
Multi-thread loading shards: 100% Completed | 83/83 [00:28<00:00,  2.94it/s]

(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:57 [dspark.py:707] DSpark draft model loaded: 75 params
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:57 [default_loader.py:572] Loading weights took 28.30 seconds
(Worker_TP3_EP3 pid=506) INFO 12-29 12:50:58 [model_runner.py:461] Model loading took 40.8 GiB memory and 151.129272 seconds
(Worker_TP0_EP0 pid=503) WARNING 12-29 12:50:59 [speculator.py:325] Draft model DSparkDeepseekV41ForCausalLM does not support external multimodal embeddings. Embeddings from the target model will not be passed to the drafter; using text-only draft inputs instead.
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:59 [utils.py:415] Backends selected for DSparkDeepseekV41ForCausalLM (/s/modelscope/Eco-Tech/DeepSeek-V4.1-Flash-1214-w4a8/):
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:59 [utils.py:415]   layer     | count | backend                  | modules
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:59 [utils.py:415]   attention |     3 | ASCEND_DSA_V41_CACHE     | model.layers.[40-42].self_attn.dsa_attn.swa_cache_layer
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:59 [utils.py:415]   attention |     3 | ASCEND_DSA_SWA           | model.layers.[40-42].self_attn.dsa_attn.dsa_attn
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:59 [utils.py:415]   linear    |    29 | unquantized [w=bfloat16] | model.{embed_tokens,context_wkv_proj}, model.layers.[40-42].self_attn.{wq_a,wq_b,wkv,wo_a,wo_b}, model.layers.[40-42].mlp.gate, model.layers.[40-42].mlp.shared_experts.{gate_up_proj,down_proj}, model.layers.[40].main_proj, model.layers.[42].markov_head.markov_w2, lm_head
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:59 [utils.py:415]   linear    |     1 | unquantized [w=float32]  | model.confidence_head.proj
(Worker_TP0_EP0 pid=503) INFO 12-29 12:50:59 [utils.py:415]   moe       |     3 | unquantized              | model.layers.[40-42].mlp.experts.routed_experts
(Worker_TP0_EP0 pid=503) INFO 12-29 12:51:01 [model_runner.py:461] Model loading took 40.8 GiB memory and 154.152257 seconds
(EngineCore pid=469) WARNING 12-29 12:51:01 [torch_utils.py:290] OMP_NUM_THREADS=4 is set; leaving Torch threads at 4 for serving. Multi-threaded torch CPU ops during serving can degrade performance through spin-wait contention and cgroup CPU-quota throttling.
(EngineCore pid=469) INFO 12-29 12:51:01 [utils.py:428] Using LBNHC KV cache layout.
(Worker_TP0_EP0 pid=503) INFO 12-29 12:51:04 [encoder_runner.py:133] Encoder cache will be initialized with a budget of 8192 tokens, and profiled with 8 image items of the maximum feature size.
(Worker_TP5_EP5 pid=508) INFO 12-29 12:51:06 [monitor.py:40] [backbone] Starting torch.compile
(Worker_TP3_EP3 pid=506) INFO 12-29 12:51:06 [monitor.py:40] [backbone] Starting torch.compile
(Worker_TP7_EP7 pid=509) INFO 12-29 12:51:06 [monitor.py:40] [backbone] Starting torch.compile
(Worker_TP2_EP2 pid=505) INFO 12-29 12:51:06 [monitor.py:40] [backbone] Starting torch.compile
(Worker_TP1_EP1 pid=504) INFO 12-29 12:51:06 [monitor.py:40] [backbone] Starting torch.compile
(Worker_TP6_EP6 pid=507) INFO 12-29 12:51:06 [monitor.py:40] [backbone] Starting torch.compile
(Worker_TP4_EP4 pid=510) INFO 12-29 12:51:06 [monitor.py:40] [backbone] Starting torch.compile
(Worker_TP0_EP0 pid=503) INFO 12-29 12:51:06 [encoder_runner.py:176] Encoder cache can hold 8192 tokens of image embeddings across requests (0.08 GiB, taken from the KV cache).
(Worker_TP0_EP0 pid=503) INFO 12-29 12:51:06 [monitor.py:40] [backbone] Starting torch.compile
(Worker_TP5_EP5 pid=508) INFO 12-29 12:51:20 [compiler_interface.py:258] AscendCompiler hash factors: {'torch_npu_version': '2.13.0.post1+dev20261216', 'enable_npugraph_ex': True, 'enable_static_kernel': False, 'enable_super_kernel': False}
(Worker_TP5_EP5 pid=508) INFO 12-29 12:51:20 [backends.py:1065] [backbone] Using cache directory: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_5_0/backbone for vLLM's torch.compile
(Worker_TP5_EP5 pid=508) INFO 12-29 12:51:20 [backends.py:1122] [backbone] Dynamo bytecode transform time: 14.10 s
(Worker_TP3_EP3 pid=506) INFO 12-29 12:51:20 [compiler_interface.py:258] AscendCompiler hash factors: {'torch_npu_version': '2.13.0.post1+dev20261216', 'enable_npugraph_ex': True, 'enable_static_kernel': False, 'enable_super_kernel': False}
(Worker_TP3_EP3 pid=506) INFO 12-29 12:51:20 [backends.py:1065] [backbone] Using cache directory: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_3_0/backbone for vLLM's torch.compile
(Worker_TP3_EP3 pid=506) INFO 12-29 12:51:20 [backends.py:1122] [backbone] Dynamo bytecode transform time: 14.37 s
(Worker_TP7_EP7 pid=509) INFO 12-29 12:51:20 [compiler_interface.py:258] AscendCompiler hash factors: {'torch_npu_version': '2.13.0.post1+dev20261216', 'enable_npugraph_ex': True, 'enable_static_kernel': False, 'enable_super_kernel': False}
(Worker_TP7_EP7 pid=509) INFO 12-29 12:51:20 [backends.py:1065] [backbone] Using cache directory: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_7_0/backbone for vLLM's torch.compile
(Worker_TP7_EP7 pid=509) INFO 12-29 12:51:20 [backends.py:1122] [backbone] Dynamo bytecode transform time: 14.37 s
(Worker_TP1_EP1 pid=504) INFO 12-29 12:51:20 [compiler_interface.py:258] AscendCompiler hash factors: {'torch_npu_version': '2.13.0.post1+dev20261216', 'enable_npugraph_ex': True, 'enable_static_kernel': False, 'enable_super_kernel': False}
(Worker_TP1_EP1 pid=504) INFO 12-29 12:51:20 [backends.py:1065] [backbone] Using cache directory: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_1_0/backbone for vLLM's torch.compile
(Worker_TP1_EP1 pid=504) INFO 12-29 12:51:20 [backends.py:1122] [backbone] Dynamo bytecode transform time: 14.45 s
(Worker_TP2_EP2 pid=505) INFO 12-29 12:51:20 [compiler_interface.py:258] AscendCompiler hash factors: {'torch_npu_version': '2.13.0.post1+dev20261216', 'enable_npugraph_ex': True, 'enable_static_kernel': False, 'enable_super_kernel': False}
(Worker_TP2_EP2 pid=505) INFO 12-29 12:51:20 [backends.py:1065] [backbone] Using cache directory: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_2_0/backbone for vLLM's torch.compile
(Worker_TP2_EP2 pid=505) INFO 12-29 12:51:20 [backends.py:1122] [backbone] Dynamo bytecode transform time: 14.48 s
(Worker_TP6_EP6 pid=507) INFO 12-29 12:51:21 [compiler_interface.py:258] AscendCompiler hash factors: {'torch_npu_version': '2.13.0.post1+dev20261216', 'enable_npugraph_ex': True, 'enable_static_kernel': False, 'enable_super_kernel': False}
(Worker_TP6_EP6 pid=507) INFO 12-29 12:51:21 [backends.py:1065] [backbone] Using cache directory: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_6_0/backbone for vLLM's torch.compile
(Worker_TP6_EP6 pid=507) INFO 12-29 12:51:21 [backends.py:1122] [backbone] Dynamo bytecode transform time: 14.61 s
(Worker_TP4_EP4 pid=510) INFO 12-29 12:51:22 [compiler_interface.py:258] AscendCompiler hash factors: {'torch_npu_version': '2.13.0.post1+dev20261216', 'enable_npugraph_ex': True, 'enable_static_kernel': False, 'enable_super_kernel': False}
(Worker_TP4_EP4 pid=510) INFO 12-29 12:51:22 [backends.py:1065] [backbone] Using cache directory: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_4_0/backbone for vLLM's torch.compile
(Worker_TP4_EP4 pid=510) INFO 12-29 12:51:22 [backends.py:1122] [backbone] Dynamo bytecode transform time: 15.60 s
(Worker_TP0_EP0 pid=503) INFO 12-29 12:51:22 [compiler_interface.py:258] AscendCompiler hash factors: {'torch_npu_version': '2.13.0.post1+dev20261216', 'enable_npugraph_ex': True, 'enable_static_kernel': False, 'enable_super_kernel': False}
(Worker_TP0_EP0 pid=503) INFO 12-29 12:51:22 [backends.py:1065] [backbone] Using cache directory: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_0_0/backbone for vLLM's torch.compile
(Worker_TP0_EP0 pid=503) INFO 12-29 12:51:22 [backends.py:1122] [backbone] Dynamo bytecode transform time: 15.46 s
(Worker_TP0_EP0 pid=503) INFO 12-29 12:51:23 [compiler_interface.py:299] enable_npugraph_ex is enabled, which will bring graph compilation optimization.
(Worker_TP5_EP5 pid=508) INFO 12-29 12:51:53 [compiler_interface.py:212] Saved compiled graph to cache: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_5_0/backbone/artifact_compile_range_1_8192_subgraph_0
(Worker_TP5_EP5 pid=508) INFO 12-29 12:51:53 [backends.py:362] [backbone] Cache the graph of compile range (1, 8192) for later use
(Worker_TP5_EP5 pid=508) INFO 12-29 12:51:53 [backends.py:378] [backbone] Compiling a graph for compile range (1, 8192) takes 30.05 s
(Worker_TP3_EP3 pid=506) INFO 12-29 12:51:54 [compiler_interface.py:212] Saved compiled graph to cache: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_3_0/backbone/artifact_compile_range_1_8192_subgraph_0
(Worker_TP3_EP3 pid=506) INFO 12-29 12:51:54 [backends.py:362] [backbone] Cache the graph of compile range (1, 8192) for later use
(Worker_TP3_EP3 pid=506) INFO 12-29 12:51:54 [backends.py:378] [backbone] Compiling a graph for compile range (1, 8192) takes 30.55 s
(Worker_TP6_EP6 pid=507) INFO 12-29 12:51:54 [compiler_interface.py:212] Saved compiled graph to cache: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_6_0/backbone/artifact_compile_range_1_8192_subgraph_0
(Worker_TP6_EP6 pid=507) INFO 12-29 12:51:54 [backends.py:362] [backbone] Cache the graph of compile range (1, 8192) for later use
(Worker_TP6_EP6 pid=507) INFO 12-29 12:51:54 [backends.py:378] [backbone] Compiling a graph for compile range (1, 8192) takes 30.69 s
(Worker_TP4_EP4 pid=510) INFO 12-29 12:51:54 [compiler_interface.py:212] Saved compiled graph to cache: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_4_0/backbone/artifact_compile_range_1_8192_subgraph_0
(Worker_TP4_EP4 pid=510) INFO 12-29 12:51:54 [backends.py:362] [backbone] Cache the graph of compile range (1, 8192) for later use
(Worker_TP4_EP4 pid=510) INFO 12-29 12:51:54 [backends.py:378] [backbone] Compiling a graph for compile range (1, 8192) takes 30.74 s
(Worker_TP7_EP7 pid=509) INFO 12-29 12:51:54 [compiler_interface.py:212] Saved compiled graph to cache: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_7_0/backbone/artifact_compile_range_1_8192_subgraph_0
(Worker_TP7_EP7 pid=509) INFO 12-29 12:51:54 [backends.py:362] [backbone] Cache the graph of compile range (1, 8192) for later use
(Worker_TP7_EP7 pid=509) INFO 12-29 12:51:54 [backends.py:378] [backbone] Compiling a graph for compile range (1, 8192) takes 31.00 s
(Worker_TP1_EP1 pid=504) INFO 12-29 12:51:54 [compiler_interface.py:212] Saved compiled graph to cache: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_1_0/backbone/artifact_compile_range_1_8192_subgraph_0
(Worker_TP1_EP1 pid=504) INFO 12-29 12:51:54 [backends.py:362] [backbone] Cache the graph of compile range (1, 8192) for later use
(Worker_TP1_EP1 pid=504) INFO 12-29 12:51:54 [backends.py:378] [backbone] Compiling a graph for compile range (1, 8192) takes 31.16 s
(Worker_TP2_EP2 pid=505) INFO 12-29 12:51:55 [compiler_interface.py:212] Saved compiled graph to cache: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_2_0/backbone/artifact_compile_range_1_8192_subgraph_0
(Worker_TP2_EP2 pid=505) INFO 12-29 12:51:55 [backends.py:362] [backbone] Cache the graph of compile range (1, 8192) for later use
(Worker_TP2_EP2 pid=505) INFO 12-29 12:51:55 [backends.py:378] [backbone] Compiling a graph for compile range (1, 8192) takes 31.73 s
(Worker_TP0_EP0 pid=503) INFO 12-29 12:51:57 [compiler_interface.py:212] Saved compiled graph to cache: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_0_0/backbone/artifact_compile_range_1_8192_subgraph_0
(Worker_TP0_EP0 pid=503) INFO 12-29 12:51:57 [backends.py:362] [backbone] Cache the graph of compile range (1, 8192) for later use
(Worker_TP0_EP0 pid=503) INFO 12-29 12:51:57 [backends.py:378] [backbone] Compiling a graph for compile range (1, 8192) takes 34.20 s
(EngineCore pid=469) INFO 12-29 12:52:03 [shm_broadcast.py:878] No available shared memory broadcast block found in 60 seconds. This typically happens when some processes are hanging or doing some time-consuming work (e.g. compilation, weight/kv cache quantization).
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:03 [decorators.py:741] [backbone] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/bd72436278b40837588804aef05c8d5afbea2868b80d8894758e2ecf091ece1a/rank_5_0/model
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:03 [monitor.py:62] [backbone] torch.compile took 57.13 s in total
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:03 [decorators.py:741] [backbone] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/bd72436278b40837588804aef05c8d5afbea2868b80d8894758e2ecf091ece1a/rank_3_0/model
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:03 [monitor.py:62] [backbone] torch.compile took 57.28 s in total
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:03 [decorators.py:741] [backbone] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/bd72436278b40837588804aef05c8d5afbea2868b80d8894758e2ecf091ece1a/rank_6_0/model
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:03 [monitor.py:62] [backbone] torch.compile took 57.10 s in total
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:03 [decorators.py:741] [backbone] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/bd72436278b40837588804aef05c8d5afbea2868b80d8894758e2ecf091ece1a/rank_4_0/model
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:03 [monitor.py:62] [backbone] torch.compile took 57.29 s in total
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:03 [decorators.py:741] [backbone] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/bd72436278b40837588804aef05c8d5afbea2868b80d8894758e2ecf091ece1a/rank_7_0/model
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:03 [monitor.py:62] [backbone] torch.compile took 57.50 s in total
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:04 [monitor.py:91] [backbone] Initial profiling/warmup run took 0.78 s
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:04 [monitor.py:40] [dspark_head] Starting torch.compile
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:04 [monitor.py:91] [backbone] Initial profiling/warmup run took 0.79 s
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:04 [monitor.py:91] [backbone] Initial profiling/warmup run took 0.78 s
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:04 [monitor.py:40] [dspark_head] Starting torch.compile
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:04 [monitor.py:40] [dspark_head] Starting torch.compile
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:04 [decorators.py:741] [backbone] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/bd72436278b40837588804aef05c8d5afbea2868b80d8894758e2ecf091ece1a/rank_1_0/model
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:04 [monitor.py:62] [backbone] torch.compile took 58.16 s in total
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:04 [monitor.py:91] [backbone] Initial profiling/warmup run took 0.74 s
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:04 [monitor.py:91] [backbone] Initial profiling/warmup run took 0.76 s
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:04 [monitor.py:40] [dspark_head] Starting torch.compile
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:04 [monitor.py:40] [dspark_head] Starting torch.compile
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:05 [monitor.py:91] [backbone] Initial profiling/warmup run took 0.75 s
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:05 [monitor.py:40] [dspark_head] Starting torch.compile
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:05 [decorators.py:741] [backbone] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/bd72436278b40837588804aef05c8d5afbea2868b80d8894758e2ecf091ece1a/rank_2_0/model
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:05 [monitor.py:62] [backbone] torch.compile took 59.06 s in total
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:05 [compiler_interface.py:258] AscendCompiler hash factors: {'torch_npu_version': '2.13.0.post1+dev20261216', 'enable_npugraph_ex': True, 'enable_static_kernel': False, 'enable_super_kernel': False}
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:05 [backends.py:1065] [dspark_head] Using cache directory: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_5_0/dspark_head for vLLM's torch.compile
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:05 [backends.py:1122] [dspark_head] Dynamo bytecode transform time: 1.42 s
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:05 [compiler_interface.py:258] AscendCompiler hash factors: {'torch_npu_version': '2.13.0.post1+dev20261216', 'enable_npugraph_ex': True, 'enable_static_kernel': False, 'enable_super_kernel': False}
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:05 [backends.py:1065] [dspark_head] Using cache directory: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_3_0/dspark_head for vLLM's torch.compile
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:05 [backends.py:1122] [dspark_head] Dynamo bytecode transform time: 1.39 s
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:05 [compiler_interface.py:258] AscendCompiler hash factors: {'torch_npu_version': '2.13.0.post1+dev20261216', 'enable_npugraph_ex': True, 'enable_static_kernel': False, 'enable_super_kernel': False}
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:05 [backends.py:1065] [dspark_head] Using cache directory: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_6_0/dspark_head for vLLM's torch.compile
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:05 [backends.py:1122] [dspark_head] Dynamo bytecode transform time: 1.40 s
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:06 [compiler_interface.py:258] AscendCompiler hash factors: {'torch_npu_version': '2.13.0.post1+dev20261216', 'enable_npugraph_ex': True, 'enable_static_kernel': False, 'enable_super_kernel': False}
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:06 [backends.py:1065] [dspark_head] Using cache directory: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_7_0/dspark_head for vLLM's torch.compile
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:06 [backends.py:1122] [dspark_head] Dynamo bytecode transform time: 1.39 s
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:06 [compiler_interface.py:258] AscendCompiler hash factors: {'torch_npu_version': '2.13.0.post1+dev20261216', 'enable_npugraph_ex': True, 'enable_static_kernel': False, 'enable_super_kernel': False}
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:06 [backends.py:1065] [dspark_head] Using cache directory: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_4_0/dspark_head for vLLM's torch.compile
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:06 [backends.py:1122] [dspark_head] Dynamo bytecode transform time: 1.42 s
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:06 [monitor.py:91] [backbone] Initial profiling/warmup run took 0.74 s
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:06 [monitor.py:40] [dspark_head] Starting torch.compile
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:06 [compiler_interface.py:258] AscendCompiler hash factors: {'torch_npu_version': '2.13.0.post1+dev20261216', 'enable_npugraph_ex': True, 'enable_static_kernel': False, 'enable_super_kernel': False}
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:06 [backends.py:1065] [dspark_head] Using cache directory: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_1_0/dspark_head for vLLM's torch.compile
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:06 [backends.py:1122] [dspark_head] Dynamo bytecode transform time: 1.38 s
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:07 [decorators.py:741] [backbone] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/bd72436278b40837588804aef05c8d5afbea2868b80d8894758e2ecf091ece1a/rank_0_0/model
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:07 [monitor.py:62] [backbone] torch.compile took 60.70 s in total
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:07 [compiler_interface.py:258] AscendCompiler hash factors: {'torch_npu_version': '2.13.0.post1+dev20261216', 'enable_npugraph_ex': True, 'enable_static_kernel': False, 'enable_super_kernel': False}
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:07 [backends.py:1065] [dspark_head] Using cache directory: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_2_0/dspark_head for vLLM's torch.compile
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:07 [backends.py:1122] [dspark_head] Dynamo bytecode transform time: 1.46 s
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:08 [monitor.py:91] [backbone] Initial profiling/warmup run took 0.79 s
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:08 [monitor.py:40] [dspark_head] Starting torch.compile
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:09 [compiler_interface.py:258] AscendCompiler hash factors: {'torch_npu_version': '2.13.0.post1+dev20261216', 'enable_npugraph_ex': True, 'enable_static_kernel': False, 'enable_super_kernel': False}
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:09 [backends.py:1065] [dspark_head] Using cache directory: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_0_0/dspark_head for vLLM's torch.compile
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:09 [backends.py:1122] [dspark_head] Dynamo bytecode transform time: 1.45 s
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:11 [compiler_interface.py:212] Saved compiled graph to cache: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_5_0/dspark_head/artifact_compile_range_1_8192_subgraph_0
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:11 [compiler_interface.py:212] Saved compiled graph to cache: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_6_0/dspark_head/artifact_compile_range_1_8192_subgraph_0
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:11 [backends.py:362] [dspark_head] Cache the graph of compile range (1, 8192) for later use
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:11 [backends.py:378] [dspark_head] Compiling a graph for compile range (1, 8192) takes 5.86 s
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:11 [compiler_interface.py:212] Saved compiled graph to cache: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_3_0/dspark_head/artifact_compile_range_1_8192_subgraph_0
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:11 [backends.py:362] [dspark_head] Cache the graph of compile range (1, 8192) for later use
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:11 [backends.py:378] [dspark_head] Compiling a graph for compile range (1, 8192) takes 5.55 s
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:11 [backends.py:362] [dspark_head] Cache the graph of compile range (1, 8192) for later use
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:11 [backends.py:378] [dspark_head] Compiling a graph for compile range (1, 8192) takes 5.58 s
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:11 [compiler_interface.py:212] Saved compiled graph to cache: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_4_0/dspark_head/artifact_compile_range_1_8192_subgraph_0
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:11 [backends.py:362] [dspark_head] Cache the graph of compile range (1, 8192) for later use
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:11 [backends.py:378] [dspark_head] Compiling a graph for compile range (1, 8192) takes 5.34 s
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:11 [compiler_interface.py:212] Saved compiled graph to cache: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_7_0/dspark_head/artifact_compile_range_1_8192_subgraph_0
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:11 [backends.py:362] [dspark_head] Cache the graph of compile range (1, 8192) for later use
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:11 [backends.py:378] [dspark_head] Compiling a graph for compile range (1, 8192) takes 5.46 s
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:11 [compiler_interface.py:212] Saved compiled graph to cache: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_1_0/dspark_head/artifact_compile_range_1_8192_subgraph_0
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:11 [backends.py:362] [dspark_head] Cache the graph of compile range (1, 8192) for later use
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:11 [backends.py:378] [dspark_head] Compiling a graph for compile range (1, 8192) takes 4.81 s
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:12 [compiler_interface.py:212] Saved compiled graph to cache: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_2_0/dspark_head/artifact_compile_range_1_8192_subgraph_0
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:12 [backends.py:362] [dspark_head] Cache the graph of compile range (1, 8192) for later use
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:12 [backends.py:378] [dspark_head] Compiling a graph for compile range (1, 8192) takes 3.96 s
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:12 [decorators.py:741] [dspark_head] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/d7fa604f2e4c8a532b6cbf10e8895990f5370cc1e914d687a53c7e95bbe10237/rank_3_0/model
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:12 [monitor.py:62] [dspark_head] torch.compile took 8.25 s in total
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:12 [decorators.py:741] [dspark_head] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/d7fa604f2e4c8a532b6cbf10e8895990f5370cc1e914d687a53c7e95bbe10237/rank_5_0/model
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:12 [monitor.py:62] [dspark_head] torch.compile took 8.59 s in total
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:12 [decorators.py:741] [dspark_head] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/d7fa604f2e4c8a532b6cbf10e8895990f5370cc1e914d687a53c7e95bbe10237/rank_4_0/model
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:12 [monitor.py:62] [dspark_head] torch.compile took 8.06 s in total
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:12 [decorators.py:741] [dspark_head] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/d7fa604f2e4c8a532b6cbf10e8895990f5370cc1e914d687a53c7e95bbe10237/rank_6_0/model
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:12 [monitor.py:62] [dspark_head] torch.compile took 8.27 s in total
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:12 [decorators.py:741] [dspark_head] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/d7fa604f2e4c8a532b6cbf10e8895990f5370cc1e914d687a53c7e95bbe10237/rank_7_0/model
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:12 [monitor.py:62] [dspark_head] torch.compile took 8.09 s in total
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:12 [monitor.py:91] [dspark_head] Initial profiling/warmup run took 0.09 s
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:12 [monitor.py:91] [dspark_head] Initial profiling/warmup run took 0.09 s
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/backends/ascend/compiler.py:1979: FutureWarning: Ascend environment variable 'TRITON_ALL_BLOCKS_PARALLEL' is deprecated and will be removed in a future release; it is ignored; automatic block mapping is managed by backend policy.
  _warn_deprecated_ascend_env_vars()
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:12 [monitor.py:91] [dspark_head] Initial profiling/warmup run took 0.09 s
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:12 [decorators.py:741] [dspark_head] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/d7fa604f2e4c8a532b6cbf10e8895990f5370cc1e914d687a53c7e95bbe10237/rank_1_0/model
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:12 [monitor.py:62] [dspark_head] torch.compile took 7.50 s in total
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/backends/ascend/compiler.py:1979: FutureWarning: Ascend environment variable 'TRITON_ALL_BLOCKS_PARALLEL' is deprecated and will be removed in a future release; it is ignored; automatic block mapping is managed by backend policy.
  _warn_deprecated_ascend_env_vars()
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:12 [monitor.py:91] [dspark_head] Initial profiling/warmup run took 0.09 s
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:12 [monitor.py:91] [dspark_head] Initial profiling/warmup run took 0.10 s
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/backends/ascend/compiler.py:1979: FutureWarning: Ascend environment variable 'TRITON_ALL_BLOCKS_PARALLEL' is deprecated and will be removed in a future release; it is ignored; automatic block mapping is managed by backend policy.
  _warn_deprecated_ascend_env_vars()
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/backends/ascend/compiler.py:1979: FutureWarning: Ascend environment variable 'TRITON_ALL_BLOCKS_PARALLEL' is deprecated and will be removed in a future release; it is ignored; automatic block mapping is managed by backend policy.
  _warn_deprecated_ascend_env_vars()
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/backends/ascend/compiler.py:1979: FutureWarning: Ascend environment variable 'TRITON_ALL_BLOCKS_PARALLEL' is deprecated and will be removed in a future release; it is ignored; automatic block mapping is managed by backend policy.
  _warn_deprecated_ascend_env_vars()
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:12 [monitor.py:91] [dspark_head] Initial profiling/warmup run took 0.09 s
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/backends/ascend/compiler.py:1979: FutureWarning: Ascend environment variable 'TRITON_ALL_BLOCKS_PARALLEL' is deprecated and will be removed in a future release; it is ignored; automatic block mapping is managed by backend policy.
  _warn_deprecated_ascend_env_vars()
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:12 [decorators.py:741] [dspark_head] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/d7fa604f2e4c8a532b6cbf10e8895990f5370cc1e914d687a53c7e95bbe10237/rank_2_0/model
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:12 [monitor.py:62] [dspark_head] torch.compile took 6.78 s in total
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:13 [monitor.py:91] [dspark_head] Initial profiling/warmup run took 0.09 s
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/backends/ascend/compiler.py:1979: FutureWarning: Ascend environment variable 'TRITON_ALL_BLOCKS_PARALLEL' is deprecated and will be removed in a future release; it is ignored; automatic block mapping is managed by backend policy.
  _warn_deprecated_ascend_env_vars()
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:13 [compiler_interface.py:212] Saved compiled graph to cache: /root/.cache/vllm/torch_compile_cache/9331a8ebe3/rank_0_0/dspark_head/artifact_compile_range_1_8192_subgraph_0
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:13 [backends.py:362] [dspark_head] Cache the graph of compile range (1, 8192) for later use
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:13 [backends.py:378] [dspark_head] Compiling a graph for compile range (1, 8192) takes 3.20 s
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:14 [decorators.py:741] [dspark_head] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/d7fa604f2e4c8a532b6cbf10e8895990f5370cc1e914d687a53c7e95bbe10237/rank_0_0/model
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:14 [monitor.py:62] [dspark_head] torch.compile took 5.98 s in total
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:14 [monitor.py:91] [dspark_head] Initial profiling/warmup run took 0.09 s
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/backends/ascend/compiler.py:1979: FutureWarning: Ascend environment variable 'TRITON_ALL_BLOCKS_PARALLEL' is deprecated and will be removed in a future release; it is ignored; automatic block mapping is managed by backend policy.
  _warn_deprecated_ascend_env_vars()
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:35 [worker.py:939] Available KV cache memory: 10.54 GiB
(EngineCore pid=469) INFO 12-29 12:52:35 [kv_cache_utils.py:1218] NPU KV cache size: 1,205,532 tokens, Maximum concurrency for 150,000 tokens per request: 8.04x
(EngineCore pid=469) INFO 12-29 12:52:35 [kv_cache_utils.py:908] kv cache group sizes (128, 32, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128)
(EngineCore pid=469) INFO 12-29 12:52:35 [kv_cache_utils.py:909] kv lcm block sizes 128
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:35 [attn_utils.py:1659] Allocating unified KV cache: 11316213760 bytes
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:35 [attn_utils.py:1659] Allocating unified KV cache: 11316213760 bytes
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:35 [attn_utils.py:1659] Allocating unified KV cache: 11316213760 bytes
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:35 [attn_utils.py:1659] Allocating unified KV cache: 11316213760 bytes
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:35 [speculator.py:489] Attention backend(s) ASCEND_DSA_V41_CACHE cannot update draft decode metadata in place; falling back to rebuilding attention metadata eagerly.
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:35 [attn_utils.py:1659] Allocating unified KV cache: 11316213760 bytes
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:35 [attn_utils.py:1659] Allocating unified KV cache: 11316213760 bytes
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:35 [attn_utils.py:1659] Allocating unified KV cache: 11316213760 bytes
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:35 [attn_utils.py:1659] Allocating unified KV cache: 11316213760 bytes
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:36 [kernel_warmup.py:209] JIT kernel warmup starting.
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:36 [kernel_warmup.py:209] JIT kernel warmup starting.
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:36 [kernel_warmup.py:209] JIT kernel warmup starting.
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:36 [kernel_warmup.py:209] JIT kernel warmup starting.
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:36 [kernel_warmup.py:209] JIT kernel warmup starting.
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:36 [kernel_warmup.py:209] JIT kernel warmup starting.
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:36 [kernel_warmup.py:209] JIT kernel warmup starting.
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:36 [kernel_warmup.py:209] JIT kernel warmup starting.
JIT kernel warmup (19 compile keys):   0%|          | 0/4 [00:00<?, ?kernel/s]JIT kernel warmup (19 compile keys):  25%|██▌       | 1/4 [00:00<00:00,  3.48kernel/s, PrepareIndexerIndicesKernel (16 keys)]/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/language/semantic.py:1782: UserWarning: tl.where with a non-boolean condition is deprecated and will error out in a future triton release. Got int8
  warnings.warn(
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:46 [kernel_warmup.py:254] JIT kernel warmup finished in 10.27s.
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:46 [worker.py:1240] Warming up V2 prefill/decode Triton kernels.
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:46 [kernel_warmup.py:254] JIT kernel warmup finished in 10.46s.
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:46 [worker.py:1240] Warming up V2 prefill/decode Triton kernels.
JIT kernel warmup (19 compile keys): 100%|██████████| 4/4 [00:10<00:00,  2.62s/kernel, _EngramJitKernel (1 keys)]            
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:46 [kernel_warmup.py:254] JIT kernel warmup finished in 10.52s.
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:46 [worker.py:1240] Warming up V2 prefill/decode Triton kernels.
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:46 [kernel_warmup.py:254] JIT kernel warmup finished in 10.60s.
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:46 [worker.py:1240] Warming up V2 prefill/decode Triton kernels.
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:46 [kernel_warmup.py:254] JIT kernel warmup finished in 10.60s.
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:46 [worker.py:1240] Warming up V2 prefill/decode Triton kernels.
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:46 [kernel_warmup.py:254] JIT kernel warmup finished in 10.65s.
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:46 [worker.py:1240] Warming up V2 prefill/decode Triton kernels.
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:47 [kernel_warmup.py:254] JIT kernel warmup finished in 10.97s.
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:47 [worker.py:1240] Warming up V2 prefill/decode Triton kernels.
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:47 [kernel_warmup.py:254] JIT kernel warmup finished in 11.10s.
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:47 [worker.py:1240] Warming up V2 prefill/decode Triton kernels.
(Worker_TP5_EP5 pid=508) INFO 12-29 12:52:47 [worker.py:1277] V2 warmup: 7.5 GiB free, scaling the warmup batch to 3844 of 8192 tokens.
(Worker_TP7_EP7 pid=509) INFO 12-29 12:52:47 [worker.py:1277] V2 warmup: 7.5 GiB free, scaling the warmup batch to 3844 of 8192 tokens.
(Worker_TP6_EP6 pid=507) INFO 12-29 12:52:47 [worker.py:1277] V2 warmup: 7.5 GiB free, scaling the warmup batch to 3844 of 8192 tokens.
(Worker_TP4_EP4 pid=510) INFO 12-29 12:52:47 [worker.py:1277] V2 warmup: 7.5 GiB free, scaling the warmup batch to 3844 of 8192 tokens.
(Worker_TP0_EP0 pid=503) INFO 12-29 12:52:47 [worker.py:1277] V2 warmup: 7.5 GiB free, scaling the warmup batch to 3844 of 8192 tokens.
(Worker_TP3_EP3 pid=506) INFO 12-29 12:52:47 [worker.py:1277] V2 warmup: 7.5 GiB free, scaling the warmup batch to 3844 of 8192 tokens.
(Worker_TP2_EP2 pid=505) INFO 12-29 12:52:47 [worker.py:1277] V2 warmup: 7.5 GiB free, scaling the warmup batch to 3844 of 8192 tokens.
(Worker_TP1_EP1 pid=504) INFO 12-29 12:52:47 [worker.py:1277] V2 warmup: 7.5 GiB free, scaling the warmup batch to 3844 of 8192 tokens.
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/backends/ascend/compiler.py:1966: FutureWarning: Ascend compile option 'has_auto_blockify_blacklist_op' is deprecated and will be removed in a future release; it is ignored; the safety flag is derived by scanning TTIR.
  normalized = _remove_deprecated_npu_options(options, in_place=True)
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/backends/ascend/compiler.py:1966: FutureWarning: Ascend compile option 'has_auto_blockify_blacklist_op' is deprecated and will be removed in a future release; it is ignored; the safety flag is derived by scanning TTIR.
  normalized = _remove_deprecated_npu_options(options, in_place=True)
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/backends/ascend/compiler.py:1966: FutureWarning: Ascend compile option 'has_auto_blockify_blacklist_op' is deprecated and will be removed in a future release; it is ignored; the safety flag is derived by scanning TTIR.
  normalized = _remove_deprecated_npu_options(options, in_place=True)
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/backends/ascend/compiler.py:1966: FutureWarning: Ascend compile option 'has_auto_blockify_blacklist_op' is deprecated and will be removed in a future release; it is ignored; the safety flag is derived by scanning TTIR.
  normalized = _remove_deprecated_npu_options(options, in_place=True)
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/backends/ascend/compiler.py:1966: FutureWarning: Ascend compile option 'has_auto_blockify_blacklist_op' is deprecated and will be removed in a future release; it is ignored; the safety flag is derived by scanning TTIR.
  normalized = _remove_deprecated_npu_options(options, in_place=True)
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/backends/ascend/compiler.py:1966: FutureWarning: Ascend compile option 'has_auto_blockify_blacklist_op' is deprecated and will be removed in a future release; it is ignored; the safety flag is derived by scanning TTIR.
  normalized = _remove_deprecated_npu_options(options, in_place=True)
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/backends/ascend/compiler.py:1966: FutureWarning: Ascend compile option 'has_auto_blockify_blacklist_op' is deprecated and will be removed in a future release; it is ignored; the safety flag is derived by scanning TTIR.
  normalized = _remove_deprecated_npu_options(options, in_place=True)
/usr/local/python3.12.13/lib/python3.12/site-packages/triton/backends/ascend/compiler.py:1966: FutureWarning: Ascend compile option 'has_auto_blockify_blacklist_op' is deprecated and will be removed in a future release; it is ignored; the safety flag is derived by scanning TTIR.
  normalized = _remove_deprecated_npu_options(options, in_place=True)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
(EngineCore pid=469) INFO 12-29 12:53:37 [shm_broadcast.py:878] No available shared memory broadcast block found in 60 seconds. This typically happens when some processes are hanging or doing some time-consuming work (e.g. compilation, weight/kv cache quantization).
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
[WARNING] AutoBlockify disabled for kernel '_bincount_kernel'. Unsafe ops: atomic operations. Enabling may cause correctness issues. The compiler keeps AutoBlockify disabled for this kernel.
Capturing CUDA graphs (FULL):   0%|          | 0/17 [00:00<?, ?it/s]Capturing CUDA graphs (FULL):   6%|▌         | 1/17 [00:01<00:20,  1.29s/it]Capturing CUDA graphs (FULL):  12%|█▏        | 2/17 [00:02<00:17,  1.18s/it]Capturing CUDA graphs (FULL):  18%|█▊        | 3/17 [00:03<00:15,  1.13s/it]Capturing CUDA graphs (FULL):  24%|██▎       | 4/17 [00:04<00:14,  1.10s/it]Capturing CUDA graphs (FULL):  29%|██▉       | 5/17 [00:05<00:13,  1.09s/it]Capturing CUDA graphs (FULL):  35%|███▌      | 6/17 [00:06<00:12,  1.09s/it]Capturing CUDA graphs (FULL):  41%|████      | 7/17 [00:07<00:10,  1.09s/it]Capturing CUDA graphs (FULL):  47%|████▋     | 8/17 [00:08<00:09,  1.09s/it]Capturing CUDA graphs (FULL):  53%|█████▎    | 9/17 [00:09<00:08,  1.09s/it]Capturing CUDA graphs (FULL):  59%|█████▉    | 10/17 [00:10<00:07,  1.07s/it]Capturing CUDA graphs (FULL):  65%|██████▍   | 11/17 [00:12<00:06,  1.07s/it]Capturing CUDA graphs (FULL):  71%|███████   | 12/17 [00:13<00:05,  1.06s/it]Capturing CUDA graphs (FULL):  76%|███████▋  | 13/17 [00:14<00:04,  1.06s/it]Capturing CUDA graphs (FULL):  82%|████████▏ | 14/17 [00:15<00:03,  1.07s/it]Capturing CUDA graphs (FULL):  88%|████████▊ | 15/17 [00:16<00:02,  1.07s/it]Capturing CUDA graphs (FULL):  94%|█████████▍| 16/17 [00:17<00:01,  1.08s/it][WARNING] AutoBlockify disabled for kernel '_bincount_kernel'. Unsafe ops: atomic operations. Enabling may cause correctness issues. The compiler keeps AutoBlockify disabled for this kernel.
(Worker_TP6_EP6 pid=507) INFO 12-29 12:54:05 [speculator.py:170] Capturing model for DSpark speculator...
[WARNING] AutoBlockify disabled for kernel '_bincount_kernel'. Unsafe ops: atomic operations. Enabling may cause correctness issues. The compiler keeps AutoBlockify disabled for this kernel.
(Worker_TP7_EP7 pid=509) INFO 12-29 12:54:05 [speculator.py:170] Capturing model for DSpark speculator...
[WARNING] AutoBlockify disabled for kernel '_bincount_kernel'. Unsafe ops: atomic operations. Enabling may cause correctness issues. The compiler keeps AutoBlockify disabled for this kernel.
(Worker_TP1_EP1 pid=504) INFO 12-29 12:54:05 [speculator.py:170] Capturing model for DSpark speculator...
[WARNING] AutoBlockify disabled for kernel '_bincount_kernel'. Unsafe ops: atomic operations. Enabling may cause correctness issues. The compiler keeps AutoBlockify disabled for this kernel.
(Worker_TP5_EP5 pid=508) INFO 12-29 12:54:05 [speculator.py:170] Capturing model for DSpark speculator...
[WARNING] AutoBlockify disabled for kernel '_bincount_kernel'. Unsafe ops: atomic operations. Enabling may cause correctness issues. The compiler keeps AutoBlockify disabled for this kernel.
(Worker_TP2_EP2 pid=505) INFO 12-29 12:54:05 [speculator.py:170] Capturing model for DSpark speculator...
[WARNING] AutoBlockify disabled for kernel '_bincount_kernel'. Unsafe ops: atomic operations. Enabling may cause correctness issues. The compiler keeps AutoBlockify disabled for this kernel.
(Worker_TP4_EP4 pid=510) INFO 12-29 12:54:05 [speculator.py:170] Capturing model for DSpark speculator...
Capturing CUDA graphs (FULL): 100%|██████████| 17/17 [00:18<00:00,  1.11s/it]Capturing CUDA graphs (FULL): 100%|██████████| 17/17 [00:18<00:00,  1.09s/it]
(Worker_TP0_EP0 pid=503) INFO 12-29 12:54:05 [speculator.py:170] Capturing model for DSpark speculator...
Capturing dspark CUDA graphs (FULL):   0%|          | 0/17 [00:00<?, ?it/s][WARNING] AutoBlockify disabled for kernel '_bincount_kernel'. Unsafe ops: atomic operations. Enabling may cause correctness issues. The compiler keeps AutoBlockify disabled for this kernel.
(Worker_TP3_EP3 pid=506) INFO 12-29 12:54:05 [speculator.py:170] Capturing model for DSpark speculator...
Capturing dspark CUDA graphs (FULL):   6%|▌         | 1/17 [00:00<00:03,  5.15it/s]Capturing dspark CUDA graphs (FULL):  12%|█▏        | 2/17 [00:00<00:02,  5.61it/s]Capturing dspark CUDA graphs (FULL):  18%|█▊        | 3/17 [00:00<00:02,  5.81it/s]Capturing dspark CUDA graphs (FULL):  24%|██▎       | 4/17 [00:00<00:02,  5.93it/s]Capturing dspark CUDA graphs (FULL):  29%|██▉       | 5/17 [00:00<00:01,  6.09it/s]Capturing dspark CUDA graphs (FULL):  35%|███▌      | 6/17 [00:01<00:01,  6.19it/s]Capturing dspark CUDA graphs (FULL):  41%|████      | 7/17 [00:01<00:01,  6.17it/s]Capturing dspark CUDA graphs (FULL):  47%|████▋     | 8/17 [00:01<00:01,  6.15it/s]/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
Capturing dspark CUDA graphs (FULL):  53%|█████▎    | 9/17 [00:04<00:07,  1.03it/s]Capturing dspark CUDA graphs (FULL):  59%|█████▉    | 10/17 [00:04<00:05,  1.38it/s]Capturing dspark CUDA graphs (FULL):  65%|██████▍   | 11/17 [00:04<00:03,  1.81it/s]Capturing dspark CUDA graphs (FULL):  71%|███████   | 12/17 [00:04<00:02,  2.29it/s]/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
Capturing dspark CUDA graphs (FULL):  76%|███████▋  | 13/17 [00:05<00:02,  1.74it/s]Capturing dspark CUDA graphs (FULL):  82%|████████▏ | 14/17 [00:05<00:01,  2.23it/s]/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
Capturing dspark CUDA graphs (FULL):  88%|████████▊ | 15/17 [00:06<00:01,  1.73it/s]Capturing dspark CUDA graphs (FULL):  94%|█████████▍| 16/17 [00:06<00:00,  2.20it/s]Capturing dspark CUDA graphs (FULL): 100%|██████████| 17/17 [00:06<00:00,  2.71it/s]Capturing dspark CUDA graphs (FULL): 100%|██████████| 17/17 [00:06<00:00,  2.48it/s]
(Worker_TP1_EP1 pid=504) INFO 12-29 12:54:13 [model_runner.py:1247] Graph capturing finished in 27 secs, took 0.52 GiB
(Worker_TP1_EP1 pid=504) INFO 12-29 12:54:13 [worker.py:1386] Free memory on device (60.59/60.96 GiB) on startup. Desired GPU memory utilization is (0.9, 54.86 GiB). Actual usage: 40.8 GiB for weights, 2.52 GiB for peak activation, 1.0 GiB for non-torch memory, 0.52 GiB for NPU graph memory. Replace gpu_memory_utilization with `--kv-cache-memory=10597732352` (9.87 GiB) to fit into requested memory, or `--kv-cache-memory=16745197568` (15.6 GiB) to fully utilize NPU free memory. Current KV cache memory: 10.54 GiB. After warmup: torch reserved memory 52.37 GiB, torch allocated memory 51.76 GiB.
(Worker_TP6_EP6 pid=507) INFO 12-29 12:54:13 [model_runner.py:1247] Graph capturing finished in 27 secs, took 0.52 GiB
(Worker_TP6_EP6 pid=507) INFO 12-29 12:54:13 [worker.py:1386] Free memory on device (60.59/60.96 GiB) on startup. Desired GPU memory utilization is (0.9, 54.86 GiB). Actual usage: 40.8 GiB for weights, 2.52 GiB for peak activation, 1.0 GiB for non-torch memory, 0.52 GiB for NPU graph memory. Replace gpu_memory_utilization with `--kv-cache-memory=10597330944` (9.87 GiB) to fit into requested memory, or `--kv-cache-memory=16744230912` (15.59 GiB) to fully utilize NPU free memory. Current KV cache memory: 10.54 GiB. After warmup: torch reserved memory 52.37 GiB, torch allocated memory 51.76 GiB.
(Worker_TP4_EP4 pid=510) INFO 12-29 12:54:13 [model_runner.py:1247] Graph capturing finished in 27 secs, took 0.52 GiB
(Worker_TP4_EP4 pid=510) INFO 12-29 12:54:13 [worker.py:1386] Free memory on device (60.59/60.96 GiB) on startup. Desired GPU memory utilization is (0.9, 54.86 GiB). Actual usage: 40.8 GiB for weights, 2.52 GiB for peak activation, 1.0 GiB for non-torch memory, 0.52 GiB for NPU graph memory. Replace gpu_memory_utilization with `--kv-cache-memory=10602016768` (9.87 GiB) to fit into requested memory, or `--kv-cache-memory=16749068288` (15.6 GiB) to fully utilize NPU free memory. Current KV cache memory: 10.54 GiB. After warmup: torch reserved memory 52.37 GiB, torch allocated memory 51.76 GiB.
(Worker_TP0_EP0 pid=503) INFO 12-29 12:54:13 [model_runner.py:1247] Graph capturing finished in 27 secs, took 0.52 GiB
(Worker_TP0_EP0 pid=503) INFO 12-29 12:54:13 [worker.py:1386] Free memory on device (60.59/60.96 GiB) on startup. Desired GPU memory utilization is (0.9, 54.86 GiB). Actual usage: 40.8 GiB for weights, 2.52 GiB for peak activation, 1.0 GiB for non-torch memory, 0.52 GiB for NPU graph memory. Replace gpu_memory_utilization with `--kv-cache-memory=10598903808` (9.87 GiB) to fit into requested memory, or `--kv-cache-memory=16746020864` (15.6 GiB) to fully utilize NPU free memory. Current KV cache memory: 10.54 GiB. After warmup: torch reserved memory 52.37 GiB, torch allocated memory 51.76 GiB.
(Worker_TP5_EP5 pid=508) INFO 12-29 12:54:13 [model_runner.py:1247] Graph capturing finished in 27 secs, took 0.52 GiB
(Worker_TP5_EP5 pid=508) INFO 12-29 12:54:13 [worker.py:1386] Free memory on device (60.59/60.96 GiB) on startup. Desired GPU memory utilization is (0.9, 54.86 GiB). Actual usage: 40.8 GiB for weights, 2.52 GiB for peak activation, 1.0 GiB for non-torch memory, 0.52 GiB for NPU graph memory. Replace gpu_memory_utilization with `--kv-cache-memory=10602688512` (9.87 GiB) to fit into requested memory, or `--kv-cache-memory=16749588480` (15.6 GiB) to fully utilize NPU free memory. Current KV cache memory: 10.54 GiB. After warmup: torch reserved memory 52.37 GiB, torch allocated memory 51.76 GiB.
(Worker_TP2_EP2 pid=505) INFO 12-29 12:54:13 [model_runner.py:1247] Graph capturing finished in 27 secs, took 0.52 GiB
(Worker_TP2_EP2 pid=505) INFO 12-29 12:54:13 [worker.py:1386] Free memory on device (60.59/60.96 GiB) on startup. Desired GPU memory utilization is (0.9, 54.86 GiB). Actual usage: 40.8 GiB for weights, 2.52 GiB for peak activation, 1.0 GiB for non-torch memory, 0.52 GiB for NPU graph memory. Replace gpu_memory_utilization with `--kv-cache-memory=10600542208` (9.87 GiB) to fit into requested memory, or `--kv-cache-memory=16747745280` (15.6 GiB) to fully utilize NPU free memory. Current KV cache memory: 10.54 GiB. After warmup: torch reserved memory 52.37 GiB, torch allocated memory 51.76 GiB.
(Worker_TP7_EP7 pid=509) INFO 12-29 12:54:13 [model_runner.py:1247] Graph capturing finished in 27 secs, took 0.52 GiB
(Worker_TP7_EP7 pid=509) INFO 12-29 12:54:13 [worker.py:1386] Free memory on device (60.59/60.96 GiB) on startup. Desired GPU memory utilization is (0.9, 54.86 GiB). Actual usage: 40.8 GiB for weights, 2.52 GiB for peak activation, 1.0 GiB for non-torch memory, 0.52 GiB for NPU graph memory. Replace gpu_memory_utilization with `--kv-cache-memory=10601385984` (9.87 GiB) to fit into requested memory, or `--kv-cache-memory=16748511232` (15.6 GiB) to fully utilize NPU free memory. Current KV cache memory: 10.54 GiB. After warmup: torch reserved memory 52.37 GiB, torch allocated memory 51.76 GiB.
(Worker_TP3_EP3 pid=506) INFO 12-29 12:54:13 [model_runner.py:1247] Graph capturing finished in 27 secs, took 0.52 GiB
(Worker_TP3_EP3 pid=506) INFO 12-29 12:54:13 [worker.py:1386] Free memory on device (60.59/60.96 GiB) on startup. Desired GPU memory utilization is (0.9, 54.86 GiB). Actual usage: 40.8 GiB for weights, 2.52 GiB for peak activation, 1.0 GiB for non-torch memory, 0.52 GiB for NPU graph memory. Replace gpu_memory_utilization with `--kv-cache-memory=10601578496` (9.87 GiB) to fit into requested memory, or `--kv-cache-memory=16748953600` (15.6 GiB) to fully utilize NPU free memory. Current KV cache memory: 10.54 GiB. After warmup: torch reserved memory 52.37 GiB, torch allocated memory 51.76 GiB.
(Worker_TP1_EP1 pid=504) INFO 12-29 12:54:15 [cpu_binding.py:561] [cpu_bind_mode] mode=topo_affinity rank=1 visible_npus=[0, 1, 2, 3, 4, 5, 6, 7]
(Worker_TP1_EP1 pid=504) INFO 12-29 12:54:15 [cpu_binding.py:645] The CPU allocation plan is as follows:
(Worker_TP1_EP1 pid=504) INFO 12-29 12:54:15 [cpu_binding.py:659] NPU1: main=[146 147 148 149 150 151 152 153 154 155 156 157 158 159 160 161 162 163 164 165 166 167 168 169 170 171 172 173 174 175 176 177 178 179 180 181 182 183 184 185 186 187 188 189]  acl=[190]  release=[[191]]
(Worker_TP1_EP1 pid=504) INFO 12-29 12:54:15 [cpu_binding.py:821] CPU affinity applied without process-wide NUMA page migration.
(Worker_TP6_EP6 pid=507) INFO 12-29 12:54:15 [cpu_binding.py:561] [cpu_bind_mode] mode=topo_affinity rank=6 visible_npus=[0, 1, 2, 3, 4, 5, 6, 7]
(Worker_TP6_EP6 pid=507) INFO 12-29 12:54:15 [cpu_binding.py:645] The CPU allocation plan is as follows:
(Worker_TP6_EP6 pid=507) INFO 12-29 12:54:15 [cpu_binding.py:659] NPU6: main=[50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70 71 72 73 74 75 76 77 78 79 80 81 82 83 84 85 86 87 88 89 90 91 92 93]  acl=[94]  release=[[95]]
(Worker_TP4_EP4 pid=510) INFO 12-29 12:54:15 [cpu_binding.py:561] [cpu_bind_mode] mode=topo_affinity rank=4 visible_npus=[0, 1, 2, 3, 4, 5, 6, 7]
(Worker_TP4_EP4 pid=510) INFO 12-29 12:54:15 [cpu_binding.py:645] The CPU allocation plan is as follows:
(Worker_TP4_EP4 pid=510) INFO 12-29 12:54:15 [cpu_binding.py:659] NPU4: main=[2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45]  acl=[46]  release=[[47]]
(Worker_TP6_EP6 pid=507) INFO 12-29 12:54:15 [cpu_binding.py:821] CPU affinity applied without process-wide NUMA page migration.
(Worker_TP4_EP4 pid=510) INFO 12-29 12:54:15 [cpu_binding.py:821] CPU affinity applied without process-wide NUMA page migration.
(Worker_TP0_EP0 pid=503) INFO 12-29 12:54:16 [cpu_binding.py:561] [cpu_bind_mode] mode=topo_affinity rank=0 visible_npus=[0, 1, 2, 3, 4, 5, 6, 7]
(Worker_TP0_EP0 pid=503) INFO 12-29 12:54:16 [cpu_binding.py:645] The CPU allocation plan is as follows:
(Worker_TP0_EP0 pid=503) INFO 12-29 12:54:16 [cpu_binding.py:659] NPU0: main=[2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45]  acl=[46]  release=[[47]]
(Worker_TP5_EP5 pid=508) INFO 12-29 12:54:16 [cpu_binding.py:561] [cpu_bind_mode] mode=topo_affinity rank=5 visible_npus=[0, 1, 2, 3, 4, 5, 6, 7]
(Worker_TP5_EP5 pid=508) INFO 12-29 12:54:16 [cpu_binding.py:645] The CPU allocation plan is as follows:
(Worker_TP5_EP5 pid=508) INFO 12-29 12:54:16 [cpu_binding.py:659] NPU5: main=[50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70 71 72 73 74 75 76 77 78 79 80 81 82 83 84 85 86 87 88 89 90 91 92 93]  acl=[94]  release=[[95]]
(Worker_TP3_EP3 pid=506) INFO 12-29 12:54:16 [cpu_binding.py:561] [cpu_bind_mode] mode=topo_affinity rank=3 visible_npus=[0, 1, 2, 3, 4, 5, 6, 7]
(Worker_TP3_EP3 pid=506) INFO 12-29 12:54:16 [cpu_binding.py:645] The CPU allocation plan is as follows:
(Worker_TP3_EP3 pid=506) INFO 12-29 12:54:16 [cpu_binding.py:659] NPU3: main=[146 147 148 149 150 151 152 153 154 155 156 157 158 159 160 161 162 163 164 165 166 167 168 169 170 171 172 173 174 175 176 177 178 179 180 181 182 183 184 185 186 187 188 189]  acl=[190]  release=[[191]]
(Worker_TP7_EP7 pid=509) INFO 12-29 12:54:16 [cpu_binding.py:561] [cpu_bind_mode] mode=topo_affinity rank=7 visible_npus=[0, 1, 2, 3, 4, 5, 6, 7]
(Worker_TP2_EP2 pid=505) INFO 12-29 12:54:16 [cpu_binding.py:561] [cpu_bind_mode] mode=topo_affinity rank=2 visible_npus=[0, 1, 2, 3, 4, 5, 6, 7]
(Worker_TP7_EP7 pid=509) INFO 12-29 12:54:16 [cpu_binding.py:645] The CPU allocation plan is as follows:
(Worker_TP7_EP7 pid=509) INFO 12-29 12:54:16 [cpu_binding.py:659] NPU7: main=[98 99 100 101 102 103 104 105 106 107 108 109 110 111 112 113 114 115 116 117 118 119 120 121 122 123 124 125 126 127 128 129 130 131 132 133 134 135 136 137 138 139 140 141]  acl=[142]  release=[[143]]
(Worker_TP2_EP2 pid=505) INFO 12-29 12:54:16 [cpu_binding.py:645] The CPU allocation plan is as follows:
(Worker_TP2_EP2 pid=505) INFO 12-29 12:54:16 [cpu_binding.py:659] NPU2: main=[98 99 100 101 102 103 104 105 106 107 108 109 110 111 112 113 114 115 116 117 118 119 120 121 122 123 124 125 126 127 128 129 130 131 132 133 134 135 136 137 138 139 140 141]  acl=[142]  release=[[143]]
(Worker_TP1_EP1 pid=504) INFO 12-29 12:54:16 [cpu_binding.py:798] NPU1(PCI 0000:c2:00.0): sq_send_trigger_irq IRQ_ID=2916 -> CPU144, cq_update_irq IRQ_ID=2917 -> CPU145
(Worker_TP0_EP0 pid=503) INFO 12-29 12:54:16 [cpu_binding.py:821] CPU affinity applied without process-wide NUMA page migration.
(Worker_TP5_EP5 pid=508) INFO 12-29 12:54:16 [cpu_binding.py:821] CPU affinity applied without process-wide NUMA page migration.
(Worker_TP3_EP3 pid=506) INFO 12-29 12:54:16 [cpu_binding.py:821] CPU affinity applied without process-wide NUMA page migration.
(Worker_TP2_EP2 pid=505) INFO 12-29 12:54:16 [cpu_binding.py:821] CPU affinity applied without process-wide NUMA page migration.
(Worker_TP7_EP7 pid=509) INFO 12-29 12:54:16 [cpu_binding.py:821] CPU affinity applied without process-wide NUMA page migration.
(Worker_TP6_EP6 pid=507) INFO 12-29 12:54:16 [cpu_binding.py:798] NPU6(PCI 0000:41:00.0): sq_send_trigger_irq IRQ_ID=1635 -> CPU48, cq_update_irq IRQ_ID=1636 -> CPU49
(Worker_TP4_EP4 pid=510) INFO 12-29 12:54:16 [cpu_binding.py:798] NPU4(PCI 0000:01:00.0): sq_send_trigger_irq IRQ_ID=1059 -> CPU0, cq_update_irq IRQ_ID=1060 -> CPU1
(Worker_TP0_EP0 pid=503) INFO 12-29 12:54:17 [cpu_binding.py:798] NPU0(PCI 0000:c1:00.0): sq_send_trigger_irq IRQ_ID=2660 -> CPU0, cq_update_irq IRQ_ID=2661 -> CPU1
(Worker_TP3_EP3 pid=506) INFO 12-29 12:54:17 [cpu_binding.py:798] NPU3(PCI 0000:82:00.0): sq_send_trigger_irq IRQ_ID=2404 -> CPU144, cq_update_irq IRQ_ID=2405 -> CPU145
(Worker_TP5_EP5 pid=508) INFO 12-29 12:54:17 [cpu_binding.py:798] NPU5(PCI 0000:02:00.0): sq_send_trigger_irq IRQ_ID=1379 -> CPU48, cq_update_irq IRQ_ID=1380 -> CPU49
(Worker_TP2_EP2 pid=505) INFO 12-29 12:54:17 [cpu_binding.py:798] NPU2(PCI 0000:81:00.0): sq_send_trigger_irq IRQ_ID=2148 -> CPU96, cq_update_irq IRQ_ID=2149 -> CPU97
(Worker_TP7_EP7 pid=509) INFO 12-29 12:54:17 [cpu_binding.py:798] NPU7(PCI 0000:42:00.0): sq_send_trigger_irq IRQ_ID=1892 -> CPU96, cq_update_irq IRQ_ID=1893 -> CPU97
(EngineCore pid=469) INFO 12-29 12:54:19 [core.py:445] init engine (profile, create kv cache, warmup model) took 197.23 s (compilation: 66.69 s)
(EngineCore pid=469) INFO 12-29 12:54:22 [vllm.py:1604] Resolved Engram configuration: EngramConfig(cpu_offload=True, disk_offload=False, embedding_across_dp=False, dp_shared_memory=False, use_thp=False, peer_group_size=0, peer_group_transport='nvlink', peer_group_fetch='sync', peer_group_rdma_inflight=8, peer_group_thp_dir=None, peer_group_store=None)
(EngineCore pid=469) INFO 12-29 12:54:22 [kernel.py:601] Final IR op priority after setting platform defaults: IrOpPriorityConfig(rms_norm=['native'], fused_add_rms_norm=['native'], gelu_and_mul_sparse=['native'], rotary_embedding=['native'], rotary_embedding_query_only=['native'])
(EngineCore pid=469) INFO 12-29 12:54:22 [platform.py:1404] The timeout interval of the HCCL operator is 1836s. Timeout in seconds for execute_model RPC calls in multiprocessing must be greater than 1836s, Set VLLM_EXECUTE_MODEL_TIMEOUT_SECONDS=3000
(EngineCore pid=469) WARNING 12-29 12:54:22 [platform.py:1885] The torch.compile model compilation path and all compiler fusion passes in vLLM Ascend are deprecated and planned for removal in the next vLLM Ascend release. See RFC #21081 for the removal plan at https://github.com/vllm-project/vllm-ascend/issues/21081
(EngineCore pid=469) INFO 12-29 12:54:22 [platform.py:2171] Set PYTORCH_NPU_ALLOC_CONF=expandable_segments:True
(EngineCore pid=469) INFO 12-29 12:54:22 [compilation.py:446] Enabled custom fusions: norm_quant, act_quant
(APIServer pid=171) INFO 12-29 12:54:22 [entry.py:135] Supported tasks: ['generate']
(APIServer pid=171) INFO 12-29 12:54:22 [factories.py:109] Scale-out endpoints are disabled. Restart vllm serve with --enable-scale-out to enable them.
(APIServer pid=171) INFO 12-29 12:54:23 [parser_manager.py:36] "auto" tool choice has been enabled.
(APIServer pid=171) INFO 12-29 12:54:23 [entry.py:139] Starting vLLM server on http://0.0.0.0:8900
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:189] Available routes are:
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /openapi.json, Methods: GET, HEAD
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /docs, Methods: GET, HEAD
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /docs/oauth2-redirect, Methods: GET, HEAD
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /redoc, Methods: GET, HEAD
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /load, Methods: GET
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /version, Methods: GET
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /kv_event_sources, Methods: GET
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /health, Methods: GET
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /health_generate, Methods: GET
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /metrics, Methods: GET
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /tokenize, Methods: POST
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /detokenize, Methods: POST
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /set_metrics_level, Methods: POST
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /v1/models, Methods: GET
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /v1/systemone, Methods: POST
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /v1/decisions, Methods: POST
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /ping, Methods: GET
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /ping, Methods: POST
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /invocations, Methods: POST
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /v1/chat/completions, Methods: POST
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /v1/chat/completions/batch, Methods: POST
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /v1/responses, Methods: POST
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /v1/responses/{response_id}, Methods: GET
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /v1/responses/{response_id}/cancel, Methods: POST
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /v1/completions, Methods: POST
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /v1/messages, Methods: POST
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /v1/messages/count_tokens, Methods: POST
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /generative_scoring, Methods: POST
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /scale_elastic_ep, Methods: POST
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /is_scaling_elastic_ep, Methods: POST
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /v1/chat/completions/render, Methods: POST (disabled)
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /v1/messages/render, Methods: POST (disabled)
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /v1/completions/render, Methods: POST (disabled)
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /v1/responses/render, Methods: POST (disabled)
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /v1/chat/completions/derender, Methods: POST (disabled)
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /v1/completions/derender, Methods: POST (disabled)
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /inference/v1/generate, Methods: POST (disabled)
(APIServer pid=171) INFO 12-29 12:54:23 [launcher.py:199] Route: /inference/v1/abort_requests, Methods: POST (disabled)
INFO:     Started server process [171]
INFO:     Waiting for application startup.
INFO:     Application startup complete.
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
(Worker_TP0_EP0 pid=503) INFO 12-29 12:54:52 [aclgraph_utils.py:157] ACL graph replay is active for the V2 target model (logged once).
INFO:     172.20.29.123:45936 - "POST /v1/chat/completions HTTP/1.1" 200 OK
(APIServer pid=171) INFO 12-29 12:54:53 [loggers.py:347] Engine 000: Avg prompt throughput: 3.6 tokens/s, Avg generation throughput: 1.6 tokens/s, Running: 0 reqs, Waiting: 0 reqs, Finished: 1 reqs, NPU KV cache usage: 0.0%, Prefix cache hit rate: 0.0%
(APIServer pid=171) INFO 12-29 12:54:53 [metrics.py:136] SpecDecoding metrics: Mean acceptance length: 2.14, Accepted throughput: 0.80 tokens/s, Drafted throughput: 2.10 tokens/s, Accepted: 8 tokens, Drafted: 21 tokens, Verified: 21 tokens, Per-position acceptance rate: 0.857, 0.286, 0.000, Avg Draft acceptance rate: 38.1%
INFO:     172.20.29.123:43370 - "POST /v1/chat/completions HTTP/1.1" 200 OK
(Worker_TP0_EP0 pid=503) INFO 12-29 12:55:02 [mmrs.py:226] Layer MMRS fused path active
(APIServer pid=171) INFO 12-29 12:55:03 [loggers.py:347] Engine 000: Avg prompt throughput: 0.0 tokens/s, Avg generation throughput: 0.0 tokens/s, Running: 0 reqs, Waiting: 0 reqs, Finished: 0 reqs, NPU KV cache usage: 0.0%, Prefix cache hit rate: 0.0%
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
(APIServer pid=171) INFO 12-29 12:55:13 [loggers.py:347] Engine 000: Avg prompt throughput: 213.6 tokens/s, Avg generation throughput: 4.3 tokens/s, Running: 0 reqs, Waiting: 0 reqs, Finished: 1 reqs, NPU KV cache usage: 0.0%, Prefix cache hit rate: 0.0%
(APIServer pid=171) INFO 12-29 12:55:13 [metrics.py:136] SpecDecoding metrics: Mean acceptance length: 1.65, Accepted throughput: 1.70 tokens/s, Drafted throughput: 7.80 tokens/s, Accepted: 17 tokens, Drafted: 78 tokens, Verified: 78 tokens, Per-position acceptance rate: 0.462, 0.154, 0.038, Avg Draft acceptance rate: 21.8%
(APIServer pid=171) INFO 12-29 12:55:23 [loggers.py:347] Engine 000: Avg prompt throughput: 0.0 tokens/s, Avg generation throughput: 0.0 tokens/s, Running: 0 reqs, Waiting: 0 reqs, Finished: 0 reqs, NPU KV cache usage: 0.0%, Prefix cache hit rate: 0.0%
INFO:     172.20.29.123:34324 - "POST /v1/chat/completions HTTP/1.1" 200 OK
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
(APIServer pid=171) INFO 12-29 12:55:43 [loggers.py:347] Engine 000: Avg prompt throughput: 11.1 tokens/s, Avg generation throughput: 16.1 tokens/s, Running: 1 reqs, Waiting: 0 reqs, Finished: 0 reqs, NPU KV cache usage: 0.2%, Prefix cache hit rate: 47.3%
(APIServer pid=171) INFO 12-29 12:55:43 [metrics.py:136] SpecDecoding metrics: Mean acceptance length: 1.84, Accepted throughput: 7.30 tokens/s, Drafted throughput: 26.10 tokens/s, Accepted: 73 tokens, Drafted: 261 tokens, Verified: 261 tokens, Per-position acceptance rate: 0.563, 0.218, 0.057, Avg Draft acceptance rate: 28.0%
(APIServer pid=171) INFO 12-29 12:55:53 [loggers.py:347] Engine 000: Avg prompt throughput: 0.0 tokens/s, Avg generation throughput: 54.8 tokens/s, Running: 1 reqs, Waiting: 0 reqs, Finished: 0 reqs, NPU KV cache usage: 0.2%, Prefix cache hit rate: 47.3%
(APIServer pid=171) INFO 12-29 12:55:53 [metrics.py:136] SpecDecoding metrics: Mean acceptance length: 1.74, Accepted throughput: 23.30 tokens/s, Drafted throughput: 94.49 tokens/s, Accepted: 233 tokens, Drafted: 945 tokens, Verified: 945 tokens, Per-position acceptance rate: 0.470, 0.200, 0.070, Avg Draft acceptance rate: 24.7%
(APIServer pid=171) INFO 12-29 12:56:03 [loggers.py:347] Engine 000: Avg prompt throughput: 0.0 tokens/s, Avg generation throughput: 52.9 tokens/s, Running: 1 reqs, Waiting: 0 reqs, Finished: 0 reqs, NPU KV cache usage: 0.2%, Prefix cache hit rate: 47.3%
(APIServer pid=171) INFO 12-29 12:56:03 [metrics.py:136] SpecDecoding metrics: Mean acceptance length: 1.70, Accepted throughput: 21.80 tokens/s, Drafted throughput: 93.29 tokens/s, Accepted: 218 tokens, Drafted: 933 tokens, Verified: 933 tokens, Per-position acceptance rate: 0.444, 0.193, 0.064, Avg Draft acceptance rate: 23.4%
(APIServer pid=171) INFO 12-29 12:56:13 [loggers.py:347] Engine 000: Avg prompt throughput: 0.0 tokens/s, Avg generation throughput: 50.7 tokens/s, Running: 1 reqs, Waiting: 0 reqs, Finished: 0 reqs, NPU KV cache usage: 0.3%, Prefix cache hit rate: 47.3%
(APIServer pid=171) INFO 12-29 12:56:13 [metrics.py:136] SpecDecoding metrics: Mean acceptance length: 1.65, Accepted throughput: 20.00 tokens/s, Drafted throughput: 92.09 tokens/s, Accepted: 200 tokens, Drafted: 921 tokens, Verified: 921 tokens, Per-position acceptance rate: 0.417, 0.169, 0.065, Avg Draft acceptance rate: 21.7%
(APIServer pid=171) INFO 12-29 12:56:23 [loggers.py:347] Engine 000: Avg prompt throughput: 0.0 tokens/s, Avg generation throughput: 55.8 tokens/s, Running: 1 reqs, Waiting: 0 reqs, Finished: 0 reqs, NPU KV cache usage: 0.3%, Prefix cache hit rate: 47.3%
(APIServer pid=171) INFO 12-29 12:56:23 [metrics.py:136] SpecDecoding metrics: Mean acceptance length: 1.88, Accepted throughput: 26.10 tokens/s, Drafted throughput: 89.09 tokens/s, Accepted: 261 tokens, Drafted: 891 tokens, Verified: 891 tokens, Per-position acceptance rate: 0.529, 0.253, 0.098, Avg Draft acceptance rate: 29.3%
(APIServer pid=171) INFO 12-29 12:56:33 [loggers.py:347] Engine 000: Avg prompt throughput: 0.0 tokens/s, Avg generation throughput: 43.2 tokens/s, Running: 0 reqs, Waiting: 0 reqs, Finished: 1 reqs, NPU KV cache usage: 0.0%, Prefix cache hit rate: 47.3%
(APIServer pid=171) INFO 12-29 12:56:33 [metrics.py:136] SpecDecoding metrics: Mean acceptance length: 1.79, Accepted throughput: 19.10 tokens/s, Drafted throughput: 72.60 tokens/s, Accepted: 191 tokens, Drafted: 726 tokens, Verified: 726 tokens, Per-position acceptance rate: 0.488, 0.231, 0.070, Avg Draft acceptance rate: 26.3%
(APIServer pid=171) INFO 12-29 12:56:43 [loggers.py:347] Engine 000: Avg prompt throughput: 0.0 tokens/s, Avg generation throughput: 0.0 tokens/s, Running: 0 reqs, Waiting: 0 reqs, Finished: 0 reqs, NPU KV cache usage: 0.0%, Prefix cache hit rate: 47.3%
INFO:     172.20.29.123:47444 - "GET /v1/models HTTP/1.1" 200 OK
INFO:     127.0.0.1:36188 - "GET / HTTP/1.1" 404 Not Found
INFO:     172.20.29.123:43276 - "POST /v1/chat/completions HTTP/1.1" 200 OK
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
(APIServer pid=171) INFO 12-29 13:03:03 [loggers.py:347] Engine 000: Avg prompt throughput: 1196.9 tokens/s, Avg generation throughput: 20.1 tokens/s, Running: 1 reqs, Waiting: 0 reqs, Finished: 0 reqs, NPU KV cache usage: 0.6%, Prefix cache hit rate: 12.6%
(APIServer pid=171) INFO 12-29 13:03:03 [metrics.py:136] SpecDecoding metrics: Mean acceptance length: 2.20, Accepted throughput: 10.90 tokens/s, Drafted throughput: 27.30 tokens/s, Accepted: 109 tokens, Drafted: 273 tokens, Verified: 273 tokens, Per-position acceptance rate: 0.593, 0.385, 0.220, Avg Draft acceptance rate: 39.9%
INFO:     172.20.29.123:43276 - "POST /v1/chat/completions HTTP/1.1" 200 OK
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.all_gather_into_tensor` is deprecated. Please use `torch.distributed.all_gather_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
/usr/local/python3.12.13/lib/python3.12/site-packages/torch/distributed/c10d_logger.py:83: FutureWarning: `torch.distributed.reduce_scatter_tensor` is deprecated. Please use `torch.distributed.reduce_scatter_single` instead.
  return func(*args, **kwargs)
(APIServer pid=171) INFO 12-29 13:03:13 [loggers.py:347] Engine 000: Avg prompt throughput: 78.8 tokens/s, Avg generation throughput: 48.8 tokens/s, Running: 1 reqs, Waiting: 0 reqs, Finished: 2 reqs, NPU KV cache usage: 0.1%, Prefix cache hit rate: 48.1%
(APIServer pid=171) INFO 12-29 13:03:13 [metrics.py:136] SpecDecoding metrics: Mean acceptance length: 2.28, Accepted throughput: 27.30 tokens/s, Drafted throughput: 64.20 tokens/s, Accepted: 273 tokens, Drafted: 642 tokens, Verified: 642 tokens, Per-position acceptance rate: 0.598, 0.393, 0.285, Avg Draft acceptance rate: 42.5%
INFO:     172.20.29.123:43276 - "POST /v1/chat/completions HTTP/1.1" 200 OK
(APIServer pid=171) INFO 12-29 13:03:23 [loggers.py:347] Engine 000: Avg prompt throughput: 0.0 tokens/s, Avg generation throughput: 58.4 tokens/s, Running: 0 reqs, Waiting: 0 reqs, Finished: 1 reqs, NPU KV cache usage: 0.0%, Prefix cache hit rate: 48.1%
(APIServer pid=171) INFO 12-29 13:03:23 [metrics.py:136] SpecDecoding metrics: Mean acceptance length: 2.38, Accepted throughput: 33.90 tokens/s, Drafted throughput: 73.79 tokens/s, Accepted: 339 tokens, Drafted: 738 tokens, Verified: 738 tokens, Per-position acceptance rate: 0.679, 0.439, 0.260, Avg Draft acceptance rate: 45.9%
(APIServer pid=171) INFO 12-29 13:03:33 [loggers.py:347] Engine 000: Avg prompt throughput: 0.0 tokens/s, Avg generation throughput: 0.0 tokens/s, Running: 0 reqs, Waiting: 0 reqs, Finished: 0 reqs, NPU KV cache usage: 0.0%, Prefix cache hit rate: 48.1%
```
