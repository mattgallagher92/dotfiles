alias p='\
docker run --rm -it \
-v "$PWD:/workspace" \
-v pi-agent-home:/root/.pi/agent \
-v agy-state:/root/.gemini/antigravity-cli \
pi-sandbox'

alias pbash='\
docker run --rm -it \
-v "$PWD:/workspace" \
-v pi-agent-home:/root/.pi/agent \
-v agy-state:/root/.gemini/antigravity-cli \
--entrypoint="" \
pi-sandbox \
bash'
