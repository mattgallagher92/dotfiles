alias pbuild='docker build -t pi-sandbox ~/dotfiles/pi/'
alias prebuild='docker build --no-cache -t pi-sandbox ~/dotfiles/pi/'

alias p='\
docker run --rm -it \
-v "$PWD:/workspace" \
-v pi-agent-home:/root/.pi/agent \
-v agy-state:/root/.gemini/antigravity-cli \
-v pnpm-store:/pnpm-store \
-v nuget-packages:/nuget-packages \
-v hris-client-node-modules:/workspace/src/client/node_modules \
pi-sandbox'

alias pusage='\
docker run --rm -it \
-v agy-state:/root/.gemini/antigravity-cli \
--entrypoint="" \
pi-sandbox \
agy usage'

alias pbash='\
docker run --rm -it \
-v "$PWD:/workspace" \
-v pi-agent-home:/root/.pi/agent \
-v agy-state:/root/.gemini/antigravity-cli \
-v pnpm-store:/pnpm-store \
-v nuget-packages:/nuget-packages \
-v hris-client-node-modules:/workspace/src/client/node_modules \
--entrypoint="" \
pi-sandbox \
bash'
