#!/usr/bin/env bash

set -euo pipefail

DIRNAME="$(dirname "$0")"
DIR="$(cd "$DIRNAME" && pwd)"

function replace_file() {
  if [[ "$#" -ne 2 ]]; then
    echo "Illegal number of parameters"
    exit 1
  fi

  local dst="$2"
  local src="$DIR/$1"

  if [[ -L "$dst" ]]; then
    rm -- "$dst"
  elif [[ -e "$dst" ]]; then
    if [[ -e "$dst.old" || -L "$dst.old" ]]; then
      echo "Cannot back up $dst: $dst.old already exists" >&2
      exit 1
    fi
    mv -- "$dst" "$dst.old"
  fi

  echo "Replace $src -> $dst"
  ln -s "$src" "$dst"
}

# Initialize submodules
if git -C "$DIR" rev-parse --is-inside-work-tree &>/dev/null; then
  git -C "$DIR" submodule update --init --recursive -- \
    3rd/antigen \
    3rd/pwndbg \
    3rd/solarized \
    3rd/tomorrow-theme
fi

configs=(bash_profile bashrc gitconfig gitignore_global ideavimrc profile tmux.conf vimrc zprofile zshrc)

# Install configs
for config in "${configs[@]}"
do
  replace_file "config/$config" "$HOME/.$config"
done

install -d -m 700 "$HOME/.ssh"

replace_file 3rd/antigen "$HOME/.antigen"

# Install pwndbg
pushd "$DIR/3rd/pwndbg" >/dev/null
./setup.sh
popd >/dev/null

# Install pyenv
if [[ "$(uname)" = 'Linux' && ! -e "$HOME/.pyenv" ]]; then
  git clone https://github.com/pyenv/pyenv.git "$HOME/.pyenv"
  git clone https://github.com/pyenv/pyenv-virtualenv.git "$HOME/.pyenv/plugins/pyenv-virtualenv"
fi

if [[ -x "$HOME/.pyenv/bin/pyenv" ]]; then
  export PATH="$HOME/.pyenv/bin:$PATH"
fi

python_meets_requirement() {
  "$1" -c 'import sys; raise SystemExit(not ((3, 12) <= sys.version_info < (3, 14)))' &>/dev/null
}

find_python() {
  local candidate
  local version

  for candidate in python3.13 python3.12 python3; do
    if command -v "$candidate" &>/dev/null; then
      candidate="$(command -v "$candidate")"
      if python_meets_requirement "$candidate"; then
        printf '%s\n' "$candidate"
        return 0
      fi
    fi
  done

  if command -v pyenv &>/dev/null; then
    while IFS= read -r version; do
      candidate="$(PYENV_VERSION="$version" pyenv which python3 2>/dev/null || true)"
      if [[ -n "$candidate" ]] && python_meets_requirement "$candidate"; then
        printf '%s\n' "$candidate"
        return 0
      fi
    done < <(pyenv versions --bare)
  fi

  return 1
}

# Install Python packages in an isolated environment
python_bin="$(find_python || true)"
if [[ -n "$python_bin" ]]; then
  "$python_bin" -m venv "$DIR/.venv"
else
  uv_bin="$(command -v uv || true)"
  if [[ -z "$uv_bin" && -x "$DIR/3rd/pwndbg/.venv/bin/uv" ]]; then
    uv_bin="$DIR/3rd/pwndbg/.venv/bin/uv"
  fi
  if [[ -z "$uv_bin" ]]; then
    echo "Python 3.12 or 3.13 is required to install the current CTF packages." >&2
    exit 1
  fi
  "$uv_bin" venv --python 3.13 --seed "$DIR/.venv"
fi

"$DIR/.venv/bin/python" -m pip install --upgrade pip
"$DIR/.venv/bin/python" -m pip install --upgrade -r "$DIR/requirements.txt"
echo "Python environment installed at $DIR/.venv"
echo "Activate it with: source $DIR/.venv/bin/activate"

# Install claude configs
mkdir -p "$HOME/.claude"
replace_file config/claude/settings.json "$HOME/.claude/settings.json"
if [[ -d "$DIR/config/claude/commands" ]]; then
  replace_file config/claude/commands "$HOME/.claude/commands"
fi

# Install Codex skills without replacing Codex-managed skills.
if [[ -d "$DIR/codex/skills" ]]; then
  mkdir -p "$HOME/.codex/skills"
  for skill in "$DIR"/codex/skills/*/; do
    [[ -d "$skill" ]] || continue
    skill_name="$(basename "$skill")"
    replace_file "codex/skills/$skill_name" "$HOME/.codex/skills/$skill_name"
  done
fi

# Install bin
mkdir -p "$HOME/bin"

if [ "$(uname)" = 'Darwin' ]; then
  replace_file bin/inkscape "$HOME/bin/inkscape"
fi

# Install rust + ropr
if ! command -v rustup &>/dev/null; then
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
fi
if [[ -f "$HOME/.cargo/env" ]]; then
  source "$HOME/.cargo/env"
fi
export PATH="$HOME/.cargo/bin:$PATH"
rustup update stable
cargo install --locked --version 0.2.26 ropr
