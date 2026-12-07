# Using pi-harness with ollama model
# See: https://pi.dev/
curl -fsSL https://pi.dev/install.sh | sh

# See: https://docs.pi.dev/latest/llama-cpp
# enviroment variables
echo 'export LLAMA_API_KEY=dummy' >> ~/.bashrc
echo 'export LLAMA_BASE_URL=http://127.0.0.1:9931/v1/' >> ~/.bashrc
source ~/.bashrc

# start server
llama serve --no-models-autoload --models-preset ~/models.ini --api-key-file ~/llama-api-key.txt

# Install extensions
# See: https://pi.dev/packages/pi-llama-cpp

pi install npm:pi-llama-cpp
pi install npm:@335g/pi-autocommit
pi install npm:pi-md-export

# start harness
pi
