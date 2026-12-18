# My pi setup

## Pi sandbox

Image definition: [Dockerfile](Dockerfile). Host wrapper commands: [bash/.bash_aliases](../bash/.bash_aliases).

### Commands

- `pbuild` — build the `pi-sandbox` image.
- `prebuild` — rebuild with `--no-cache` (e.g. to update `pi` or CLI versions).
- `p` — run `pi` in `pi-sandbox` with `$PWD` mounted at `/workspace`.
- `pres` — run `pi --resume` in `pi-sandbox` to pick a session to resume.
- `pbash` — open a `bash` shell inside `pi-sandbox` with the same mounts.
- `pusage` — run `agy usage` against persisted Antigravity state.

### Persisted volumes

- `pi-agent-home` (`/root/.pi/agent`) — `pi` configuration and session state.
- `agy-state` (`/root/.gemini/antigravity-cli`) — Antigravity CLI auth/state.
- `pnpm-store`, `nuget-packages`, `hris-client-node-modules` — package caches and container-side `node_modules` (`pnpm` uses file copies because hardlinks cannot cross mount boundaries).
- `dotnet-tool-cache` (`/root/.dotnet/toolResolverCache`) — local .NET tool resolver index so restored tools (whose binaries live in `nuget-packages`) work across container restarts without re-running `dotnet tool restore`.
- `dotnet-artifacts` (`/dotnet-artifacts`) — persisted .NET `bin`/`obj` build outputs, scoped per host working directory so incremental builds survive container restarts without colliding across repos or worktrees.

### Git isolation

When launched from a repository or linked worktree root, `_pi_docker` mounts `.git` (and the shared `--git-common-dir` for worktrees) read-only with `GIT_OPTIONAL_LOCKS=0`.

- Read-only commands (`git status`, `git diff`, `git log`, etc.) work inside the container; mutating operations (commits, branches, stashes) are done on the host.
- Prevents the container (which runs as `root`) from modifying hooks/config/refs or creating `root`-owned files inside `.git`.
- Assumes Git's default absolute worktree paths (not `worktree.useRelativePaths = true`).
- The image sets `safe.directory '*'` to bypass Git's dubious-ownership check on host-owned mounts.

### .NET build isolation

The container sets `UseArtifactsOutput=true`, `ArtifactsPath=/dotnet-artifacts/default`, and `NUGET_PACKAGES=/nuget-packages` so container `dotnet` builds don't overwrite host `obj/project.assets.json` (which would break host `fsautocomplete`). `_pi_docker` mounts the `dotnet-artifacts` volume at `/dotnet-artifacts` and overrides `ArtifactsPath` to a per-directory subdirectory (`/dotnet-artifacts/<name>-<hash>`) so incremental builds persist across runs without colliding between repos or worktrees.

If a repo explicitly sets `OutputPath`/`BaseIntermediateOutputPath` (causing `NETSDK1199`/`NETSDK1200`) or has scripts expecting `bin/Debug/...` inside `/workspace`, unset `UseArtifactsOutput` / `ArtifactsPath` for that run (e.g. `-e UseArtifactsOutput=false`).
