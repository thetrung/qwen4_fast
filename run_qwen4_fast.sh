#!/bin/bash
# Run qwen4-fast with split GGUF files

# Set library path for CUDA 12
export LD_LIBRARY_PATH=/usr/local/lib/ollama/cuda_v12:$LD_LIBRARY_PATH

# Navigate to qwen4_fast directory
cd /home/thetrung/Documents/Forks/qwen4_fast

# Run serve.py with downloaded IQ model (GPU now fully free)
uv run tools/serve.py \
  --track iq3_xxs \
  --iq-model ~/.qwen4_fast/models/iq3_xxs/qwen4_iq.q4iq \
  --models-dir ~/.qwen4_fast/models \
  --max-seq 262144 \
  --kv int4 \
  --mode hybrid \
  --expert-profile ~/.qwen4_fast/models/iq3_xxs/expert_profile_q4ep.bin \
  --port 8080 \
  --host 127.0.0.1
