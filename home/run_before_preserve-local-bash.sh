#!/bin/sh
#
# Runs before every `chezmoi apply`, before any dotfile is written.
#
# A machine's own ~/.bashrc or ~/.bash_profile (the distro default, or one an
# image or installer set up) would otherwise be overwritten by chezmoi. Move it
# to ~/.bashrc.local / ~/.bash_profile.local instead, which the managed files
# source, so the machine's settings keep working without entering this repo.

for f in .bashrc .bash_profile; do
  src="$HOME/$f"
  dst="$HOME/$f.local"

  # Only regular files (not the old setup's symlinks) that chezmoi didn't write,
  # recognized by the header line every managed bash file carries
  if [ -f "$src" ] && [ ! -L "$src" ] && ! grep -q "by Matt Ladany" "$src"; then
    if [ -e "$dst" ]; then
      # Never clobber an existing .local file: back the old file up instead
      dst="$dst.bak.$(date +%Y%m%d%H%M%S)"
      note="a backup, not sourced: merge it into ~/$f.local by hand"
    else
      note="sourced by the new ~/$f"
    fi
    mv "$src" "$dst"
    echo "Moved ~/$f to ~/${dst#"$HOME"/} ($note)" >&2
  fi
done
