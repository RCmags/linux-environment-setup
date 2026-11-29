# See: https://llama.app/docs/installation
# Enable MTP: https://unsloth.ai/docs/models/mtp#gemma-4-mtp

curl -LsSf https://llama.app/install.sh | sh

llama cli -cl # display models @ ~/.cache/huggingface

# :: light models
llama download -hf unsloth/gemma-4-E2B-it-GGUF:Q4_K_M 
llama download -hf turintech/Qwen3.5-0.8B-Artemis-GGUF:Q4_K_M

# :: heavy models
#llama download -hf unsloth/Qwen3.6-35B-A3B-MTP-GGUF:UD-IQ2_M # run with mtp; relatively fast ~14 tk/s at times
#llama download -hf unsloth/Inkling-2-Mini-GGUF:UD-Q2_K_XL
llama download -hf unsloth/GLM-4.7-Flash-REAP-23B-A3B-GGUF:UD-IQ2_M

# NOTE: 
# - Set context window or model will eat up FULL context window (huge ram use!)
# - Models are stored at `/home/user/.cache/huggingface/hub/`

# Models:
# https://huggingface.co/unsloth/gemma-4-E2B-it-GGUF
# https://huggingface.co/unsloth/Qwen3.6-35B-A3B-MTP-GGUF
# https://huggingface.co/unsloth/GLM-4.7-Flash-REAP-23B-A3B-GGUF
# https://huggingface.co/unsloth/Inkling-2-Mini-GGUF

# Aider configuration
# https://mljourney.com/how-to-use-aider-with-a-local-llm/

echo 'export OPENAI_API_KEY=dummy' >> ~/.bashrc
echo 'export OPENAI_API_BASE=http://127.0.0.1:9931/v1/' >> ~/.bashrc
source ~/.bashrc

# Default port: http://127.0.0.1:9931 

# Store presets in home folder:
cp models.ini ~/models.ini
cp .aider.model.metadata.json ~/.aider.model.metadata.json

# run aider
# :: serve model
llama serve --models-preset ~/models.ini #--port 9931

# :: run harness
aider --model openai/gemma4-e2b



