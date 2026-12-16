# My pi setup

## Pi sandbox

### Build

Build with

```
docker build -t pi-sandbox ~/dotfiles/pi/
```

Force rebuild (e.g. to update pi version) with

```
docker build --no-cache -t pi-sandbox ~/dotfiles/pi/
```

### Run

Run with

```
docker run --rm -it \
-v "$PWD:/workspace" \
-v pi-agent-home:/root/.pi/agent \
-v agy-state:/root/.gemini/antigravity-cli \
-v pnpm-store:/pnpm-store \
-v hris-client-node-modules:/workspace/src/client/node_modules \
pi-sandbox
```

Run bash inside the container with

```
docker run --rm -it \
-v "$PWD:/workspace" \
-v pi-agent-home:/root/.pi/agent \
-v agy-state:/root/.gemini/antigravity-cli \
-v pnpm-store:/pnpm-store \
-v hris-client-node-modules:/workspace/src/client/node_modules \
--entrypoint="" \
pi-sandbox \
bash
```
