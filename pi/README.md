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
-v nuget-packages:/nuget-packages \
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
-v nuget-packages:/nuget-packages \
-v hris-client-node-modules:/workspace/src/client/node_modules \
--entrypoint="" \
pi-sandbox \
bash
```

### .NET build isolation

The container sets `UseArtifactsOutput=true`, `ArtifactsPath=/tmp/pi-sandbox-dotnet-artifacts`, and `NUGET_PACKAGES=/nuget-packages` so container `dotnet` builds don't overwrite host `obj/project.assets.json` (which would break host `fsautocomplete`).

If a repo explicitly sets `OutputPath`/`BaseIntermediateOutputPath` (causing `NETSDK1199`/`NETSDK1200`) or has scripts expecting `bin/Debug/...` inside `/workspace`, unset `UseArtifactsOutput` / `ArtifactsPath` for that run (e.g. `-e UseArtifactsOutput=false`).
