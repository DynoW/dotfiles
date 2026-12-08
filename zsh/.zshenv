# Deduplicate PATH array automatically
typeset -U path PATH

# Base user & tool paths
path=(
  "$HOME/.local/bin"
  "$HOME/bin"
  "$HOME/go/bin"
  "$HOME/.local/share/pnpm"
  $path
  "/usr/local/bin"
  "/usr/local/go/bin"
)
export PNPM_HOME="$HOME/.local/share/pnpm"

# Rust
if [[ -f "$HOME/.cargo/env" ]]; then
  . "$HOME/.cargo/env"
fi

# ZVM
export ZVM_INSTALL="$HOME/.zvm/self"
if [[ -d "$ZVM_INSTALL" ]]; then
  path=("$HOME/.zvm/bin" "$ZVM_INSTALL" $path)
fi

# Environment defaults & secrets
export VIRTUAL_ENV_DISABLE_PROMPT=1
export DOCKER_HOST="unix://${XDG_RUNTIME_DIR}/podman/podman.sock"

if [[ -f "$HOME/.env.secrets" ]]; then
  set -a
  source "$HOME/.env.secrets"
  set +a
fi