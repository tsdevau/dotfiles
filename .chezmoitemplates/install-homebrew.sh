# Verify that Homebrew is installed
# Load it first if it is installed but not yet on PATH (a fresh machine).
for brew_bin in /opt/homebrew/bin/brew /usr/local/bin/brew; do
  if ! command -v brew &>/dev/null && [[ -x "$brew_bin" ]]; then
    eval "$("$brew_bin" shellenv)"
  fi
done
if ! command -v brew &>/dev/null; then
  log_warn "Homebrew is not installed. Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  if [[ $(uname -m) == 'arm64' ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  else
    eval "$(/usr/local/bin/brew shellenv)"
  fi
fi
