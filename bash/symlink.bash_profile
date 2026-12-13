#!/usr/bin/env bash
#
#.bash_profile by Matt Ladany

# Homebrew (Apple Silicon installs to /opt/homebrew, which isn't on the default PATH)
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Rust (rustup's env script adds ~/.cargo/bin to PATH)
if [ -f "$HOME/.cargo/env" ]; then
  source "$HOME/.cargo/env"
fi

# Append a directory to PATH if it exists and isn't already there
path_append () {
  if [ -d "$1" ]; then
    case ":$PATH:" in
      *":$1:"*) ;;
      *) PATH="$PATH:$1" ;;
    esac
  fi
}

path_append /opt/gradle/bin
path_append /opt/maven/bin
path_append /Library/TeX/texbin  # MacTeX's year-independent symlink

# Claude Code (native installer puts it in ~/.local/bin; claude.exe on Windows)
if [ -x "$HOME/.local/bin/claude" ] || [ -x "$HOME/.local/bin/claude.exe" ]; then
  path_append "$HOME/.local/bin"
fi
export PATH
unset -f path_append

# git tab completion
if [ -f "$HOME/.git-completion.bash" ]; then
  source "$HOME/.git-completion.bash"
fi

# macOS-specific values
if [ "$(uname -s)" = "Darwin" ]; then
  defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false
fi

# sourcing .bashrc if it exists (last, so it sees the full PATH)
if [ -f "$HOME/.bashrc" ]; then
  source "$HOME/.bashrc"
fi
