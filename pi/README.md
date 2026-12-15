# My pi setup

## Pi sandbox

### Build

Build with

```
docker build -t pi-sandbox -f ./Dockerfile.pi .
```

Force rebuild (e.g. to update pi version) with

```
docker build --no-cache -t pi-sandbox -f ./Dockerfile.pi .
```

### Run

Run with

```
docker run --rm -it \
-v "$PWD:/workspace" \
-v pi-agent-home:/root/.pi/agent \
-v agy-state:/root/.gemini/antigravity-cli \
pi-sandbox
```

Run bash inside the container with

```
docker run --rm -it \
-v "$PWD:/workspace" \
-v pi-agent-home:/root/.pi/agent \
-v agy-state:/root/.gemini/antigravity-cli \
--entrypoint="" \
pi-sandbox \
bash
```
