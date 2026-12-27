# My Dotfiles

[![CI](https://github.com/mattladany/dotfiles/actions/workflows/ci.yml/badge.svg)](https://github.com/mattladany/dotfiles/actions/workflows/ci.yml) [![License](https://img.shields.io/badge/License-MIT-blue.svg)](https://raw.githubusercontent.com/mattladany/dotfiles/master/LICENSE)

These are my configuration and customization files for Linux and Windows (PowerShell), managed with [chezmoi](https://www.chezmoi.io/). The files chezmoi copies into `$HOME` live in [`home/`](home).

## Prerequisites

For Windows, see [Windows](#windows) instead.

* bash
* git
* vim
* tmux (3.0+)
* curl
* A Powerline or Nerd Font, for vim-airline's symbols. Install it on the machine running your terminal emulator (for SSH or the Cloud Workstations web terminal, that's your local machine, not the remote host) and select it in the terminal's settings

On GCP Cloud Workstations, anything installed outside `$HOME` is lost when the workstation restarts, so bake the tools above (everything but the font) into the workstation image rather than installing them with `apt`.

vim and tmux plugins install themselves the first time vim and tmux start. The [Starship](https://starship.rs/) prompt installs itself into `~/.local/bin` on `chezmoi apply`; until it does, bash falls back to a plain `[user@host] [~/dir]$` prompt.

## Installation

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b ~/.local/bin init --apply mattladany
```

This installs chezmoi to `~/.local/bin`, clones this repository to `~/.local/share/chezmoi`, and copies the dotfiles into `$HOME`. Follow this up with:

```sh
exec bash -l
```

to replace the current shell with a fresh login shell.

### Windows

This sets up PowerShell (both Windows PowerShell 5.1 and PowerShell 7) with Starship and most of the bash aliases, plus Vim. The bash and tmux files are skipped. It overwrites any existing `~/.vimrc` and `~/.config/starship.toml`.

1. Install Git and Vim, if you don't have them:

   ```powershell
   winget install --id Git.Git -e
   winget install --id vim.vim -e
   ```

2. Let PowerShell run local scripts, which Windows blocks by default. Without this, your profile can't load. It only affects your user:

   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```

3. Install chezmoi to `~/.local/bin` and apply the dotfiles:

   ```powershell
   iex "&{$(irm 'https://get.chezmoi.io/ps1')} -b '~/.local/bin' -- init --apply mattladany"
   ```

4. Open a new terminal.

For vim-airline's symbols, install a Nerd Font (for example `winget install --id DEVCOM.JetBrainsMonoNerdFont -e`) and select it in Windows Terminal under Settings > Defaults > Appearance.

### Machine-specific settings

If the machine already has its own `~/.bashrc` or `~/.bash_profile` (a distro default, or one set up by an image or installer), `chezmoi apply` moves it to `~/.bashrc.local` or `~/.bash_profile.local` instead of overwriting it. The managed files source those, so the machine's settings keep working without being added to this repository. Put any other settings for just one machine there too.

On Windows, `chezmoi apply` keeps your existing `$PROFILE` and adds one line to it that loads `~/.config/powershell/profile.ps1`. Put settings for just one machine in `$PROFILE`, below that line.

## Making changes

Edit a file through chezmoi so the change lands in the source repository:

```sh
chezmoi edit --apply ~/.bashrc   # or the bashrc, bashprof, vimrc, tconf and starconf aliases
chezmoi cd                       # then commit and push as usual
```

In PowerShell, the equivalents are `psprof`, `vimrc` and `starconf`; `sprof` reloads the PowerShell profile.

To pull in changes made on another machine: `chezmoi update`.
