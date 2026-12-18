FROM ubuntu:26.10

RUN apt-get update \
  && apt-get install -y --no-install-recommends bash ca-certificates git ripgrep dotnet-sdk-11.0 npm curl \
  && rm -rf /var/lib/apt/lists/*
RUN npm install -g pnpm@12.29.0
RUN npm install -g --ignore-scripts @earendil-works/pi-coding-agent
RUN npm install -g @fission-ai/openspec@latest
RUN curl -fsSL https://antigravity.google/cli/install.sh | bash -s -- --dir /usr/local/bin
RUN pi install npm:@estebanforge/pi-antigravity-bridge

ENV PNPM_CONFIG_STORE_DIR=/pnpm-store \
    # Use file copies; hard links can't cross /pnpm-store and /workspace, due to being on different filesystems.
    PNPM_CONFIG_PACKAGE_IMPORT_METHOD=copy \
    # Keep container bin/obj out of /workspace so container restores don't clobber host obj/project.assets.json (which breaks host fsautocomplete).
    UseArtifactsOutput=true \
    ArtifactsPath=/dotnet-artifacts/default \
    NUGET_PACKAGES=/nuget-packages
RUN mkdir -p /pnpm-store /nuget-packages /dotnet-artifacts /root/.dotnet/toolResolverCache
# Container runs as root against host-owned mounts; bypass Git's dubious-ownership check.
RUN git config --system --add safe.directory '*'

WORKDIR /workspace
ENTRYPOINT ["pi"]
