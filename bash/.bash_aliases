alias pbuild='docker build -t pi-sandbox ~/dotfiles/pi/'
alias prebuild='docker build --no-cache -t pi-sandbox ~/dotfiles/pi/'

alias pusage='\
docker run --rm -it \
-v agy-state:/root/.gemini/antigravity-cli \
--entrypoint="" \
pi-sandbox \
agy usage'

unalias p pres pbash 2>/dev/null

_pi_docker() {
  local extra_args=()
  local git_dir git_common_dir
  local workspace_hash workspace_slug workspace_id

  workspace_hash="$(printf '%s' "$PWD" | sha256sum)"
  workspace_hash="${workspace_hash:0:12}"
  workspace_slug="${PWD##*/}"
  workspace_slug="${workspace_slug//[^[:alnum:]._-]/-}"
  workspace_id="${workspace_slug:+${workspace_slug}-}${workspace_hash}"

  if git_common_dir="$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null)" \
     && git_dir="$(git rev-parse --path-format=absolute --git-dir 2>/dev/null)"; then
    if [[ "$git_common_dir" != "$git_dir" && -f "$PWD/.git" ]]; then
      # Linked worktree: mount shared git dir and worktree pointer file read-only
      extra_args+=(
        -v "$git_common_dir:$git_common_dir:ro"
        -v "$PWD/.git:/workspace/.git:ro"
        -e GIT_OPTIONAL_LOCKS=0
      )
    elif [[ -d "$PWD/.git" && "$git_dir" -ef "$PWD/.git" ]]; then
      # Regular repo: over-mount .git read-only
      extra_args+=(
        -v "$PWD/.git:/workspace/.git:ro"
        -e GIT_OPTIONAL_LOCKS=0
      )
    fi
  fi

  docker run --rm -it \
    -v "$PWD:/workspace" \
    "${extra_args[@]}" \
    -v pi-agent-home:/root/.pi/agent \
    -v agy-state:/root/.gemini/antigravity-cli \
    -v pnpm-store:/pnpm-store \
    -v nuget-packages:/nuget-packages \
    -v dotnet-tool-cache:/root/.dotnet/toolResolverCache \
    -v dotnet-artifacts:/dotnet-artifacts \
    -e "ArtifactsPath=/dotnet-artifacts/$workspace_id" \
    -v hris-client-node-modules:/workspace/src/client/node_modules \
    "$@"
}

p()     { _pi_docker pi-sandbox "$@"; }
pres()  { _pi_docker pi-sandbox --resume "$@"; }
pbash() { _pi_docker --entrypoint="" pi-sandbox bash "$@"; }
