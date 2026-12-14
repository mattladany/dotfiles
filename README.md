# My Dotfiles

[![CI](https://github.com/mattladany/dotfiles/actions/workflows/ci.yml/badge.svg)](https://github.com/mattladany/dotfiles/actions/workflows/ci.yml) [![License](https://img.shields.io/badge/License-MIT-blue.svg)](https://raw.githubusercontent.com/mattladany/dotfiles/master/LICENSE)

These are my configuration and customization files for Linux, managed with [chezmoi](https://www.chezmoi.io/). The files chezmoi copies into `$HOME` live in [`home/`](home).

## Dependencies

* _bash (version >= 3.2)_
* _vim (version >= 8.1)_
* _git_
* _tmux (version >= 3.2)_
* _curl_
* A Powerline or Nerd Font in your terminal, for vim-airline's symbols

On GCP Cloud Workstations, anything installed outside `$HOME` is lost when the workstation restarts, so bake these into the workstation image rather than installing them with `apt`.

vim and tmux plugins install themselves the first time vim and tmux start. The [Starship](https://starship.rs/) prompt installs itself into `~/.local/bin` on `chezmoi apply`; until it does, bash falls back to a plain `[user@host] [~/dir]$` prompt.

## Installation

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b ~/.local/bin init --apply mattladany
```

This installs chezmoi to `~/.local/bin`, clones this repository to `~/.local/share/chezmoi`, and copies the dotfiles into `$HOME`.

## Making changes

Edit a file through chezmoi so the change lands in the source repository:

```sh
chezmoi edit --apply ~/.bashrc   # or the bashrc, bashprof, vimrc, tconf and starconf aliases
chezmoi cd                       # then commit and push as usual
```

To pull in changes made on another machine: `chezmoi update`.

## Migrating from the old symlink setup

Machines set up with the old `install/bootstrap.sh` have `~/.bashrc` and friends symlinked into a clone of this repository. Run the installation command above; `chezmoi apply` replaces each symlink with a regular file. Once `chezmoi diff` shows nothing, the old clone can be deleted.

## To Do's

* [x] Update each symlink file one by one to make sure it works with today's versions
  * [x] `bash/symlink.bash_profile`
  * [x] `bash/symlink.bashrc`
  * [x] `tmux/symlink.tmux.conf`
  * [x] `vim/symlink.vimrc`
* [x] Swap Travis CI for GitHub Actions
* [x] Swap `install/bootstrap.sh` for chezmoi
* [x] Swap the custom `PS1` prompt for Starship
