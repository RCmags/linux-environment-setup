# See: https://llama.app/docs/installation
# https://github.com/ggml-org/llama.cpp

curl -LsSf https://llama.app/install.sh | sh

llama cli -cl # display models @ ~/.cache/huggingface

# :: light models
#llama download -hf unsloth/gemma-4-E2B-it-GGUF:Q4_K_M 
llama download -hf turintech/Qwen3.5-0.8B-Artemis-GGUF:Q4_K_M
#llama download -hf openbmb/MiniCPM5-1B-GGUF:Q4_K_M

# :: heavy models
    # smaller and similar to qwen3.6; overthinks on long context; stick to qwen
#llama download -hf openbmb/MiniCPM5-15B-A2.5B-GGUF:Q4_K_M # -hff openbmb/MiniCPM5-15B-A2.5B-DSpark-GGUF

    # run with mtp; relatively fast ~14 tk/s at times
llama download -hf unsloth/Qwen3.6-35B-A3B-MTP-GGUF:UD-IQ2_M 

    # slow but very smart
llama download -hf ukisai/Swift-Qwen4-35B-A3B-GGUF:IQ2_S

    # very slow yet smart; drafter can slow down tokens
#llama download -hf ISTA-DASLab/Inkling-2-Mini-GSQ-RCO-GGUF -hff dspark-Inkling-2-Mini-Q8_0.gguf 

    # heavy model with decoder
#llama download -hf crucible-labs/Qwen3.6-35B-A3B-REAP-48-v2-GGUF
#llama download -hf Alittlehammmer/Qwen3.6-35B-A3B-DFlash-GGUF-llama.cpp:Q4_K_M

    # not as smart as qwen
#llama download -hf unsloth/GLM-4.7-Flash-REAP-23B-A3B-GGUF:UD-IQ2_M 

# NOTE: 
# - Set context window or model will eat up FULL context window (huge ram use!)
# - Models are stored at `/home/user/.cache/huggingface/hub/`
# - Use MTP where possible: https://unsloth.ai/docs/models/mtp#qwen3.6-mtp
#   See: https://unsloth.ai/docs/models/mtp#gemma-4-mtp
# Quantize Kv cache: https://openclawdc.com/blog/kv-cache-quantization-q8-vs-q4-vram/

# Models:
# :: full models
# NOTE: Opt for models with ~2B active parameters for 15 tk/s or more.
# https://huggingface.co/unsloth/gemma-4-E2B-it-GGUF
# https://huggingface.co/unsloth/Qwen3.6-35B-A3B-MTP-GGUF
# https://huggingface.co/ISTA-DASLab/Inkling-2-Mini-GSQ-RCO-GGUF
# https://huggingface.co/prism-ml/Ternary-Bonsai-2.5-27B-GGUF <-- too many active params

# :: mini CPM
# https://github.com/OpenBMB/MiniCPM/blob/main/docs/deployment/minicpm5-15b-a2.5b/llama_cpp.md
# https://huggingface.co/openbmb/MiniCPM5-15B-A2.5B-GGUF
# https://huggingface.co/openbmb/MiniCPM5-15B-A2.5B-DSpark-GGUF
# :: coding fine tune/ uncensored
# https://huggingface.co/nokeepai/MiniCPM5-15B-A2.5B-Unbound

    # smaller models
# https://huggingface.co/openbmb/MiniCPM5-1B-GGUF

# :: expert pruned models (smaller, similar speed)
# https://huggingface.co/unsloth/GLM-4.7-Flash-REAP-23B-A3B-GGUF
# https://huggingface.co/crucible-labs/Qwen3.6-35B-A3B-REAP-48-v2-GGUF

# Aider configuration
# https://mljourney.com/how-to-use-aider-with-a-local-llm/
# https://www.simplified.guide/llama-cpp/server-set-api-key

echo 'export OPENAI_API_KEY=dummy' >> ~/.bashrc
echo 'export OPENAI_API_BASE=http://127.0.0.1:9931/v1/' >> ~/.bashrc
source ~/.bashrc

# Default port: http://127.0.0.1:9931 

# Store presets in home folder:
# See: https://github.com/ggml-org/llama.cpp/blob/master/docs/preset.md
cp models.ini ~/models.ini
cp .aider.model.metadata.json ~/.aider.model.metadata.json
cp llama-api-key.txt ~/llama-api-key.txt

# run aider
# :: serve model
# See: https://llama.app/docs/serve
llama serve --models-preset ~/models.ini #--port 9931

# :: run harness
aider --model openai/gemma4-e2b



