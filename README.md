# My Dotfiles

[![CI](https://github.com/mattladany/dotfiles/actions/workflows/ci.yml/badge.svg)](https://github.com/mattladany/dotfiles/actions/workflows/ci.yml) [![License](https://img.shields.io/badge/License-MIT-blue.svg)](https://raw.githubusercontent.com/mattladany/dotfiles/master/LICENSE)

These are my configuration and customization files for Linux and Windows (PowerShell), managed with [chezmoi](https://www.chezmoi.io/). The files chezmoi copies into `$HOME` live in [`home/`](home).

## Prerequisites

For Windows, see [Windows](#windows) instead.

* bash
* git (2.37+)
* vim
* tmux (3.0+)
* curl
* A Powerline or Nerd Font, for vim-airline's symbols. Install it on the machine running your terminal emulator (for SSH or the Cloud Workstations web terminal, that's your local machine, not the remote host) and select it in the terminal's settings

On GCP Cloud Workstations, anything installed outside `$HOME` is lost when the workstation restarts, so bake the tools above (everything but the font) into the workstation image rather than installing them with `apt`.

vim and tmux plugins install themselves the first time vim and tmux start. The [Starship](https://starship.rs/) prompt installs itself into `~/.local/bin` on `chezmoi apply`; until it does, bash falls back to a plain `[user@host] [~/dir]$` prompt. [delta](https://github.com/dandavison/delta) (git diffs) and [fzf](https://github.com/junegunn/fzf) (fuzzy history and file search in bash, Linux only) install the same way.

The rule for new tools: if it's a single self-contained binary, chezmoi downloads a pinned version ([`.chezmoiexternal.toml.tmpl`](home/.chezmoiexternal.toml.tmpl)). If it's a standard system package, like vim or tmux, it's a prerequisite.

## Installation

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b ~/.local/bin init --apply mattladany
```

This installs chezmoi to `~/.local/bin`, clones this repository to `~/.local/share/chezmoi`, and copies the dotfiles into `$HOME`. Follow this up with:

```sh
exec bash -l
```

to replace the current shell with a fresh login shell. Then [set your git identity](#machine-specific-settings), if the machine doesn't have one yet.

### Windows

This sets up PowerShell (both Windows PowerShell 5.1 and PowerShell 7) with Starship and most of the bash aliases, plus Vim, git with delta, and Windows Terminal's font. The bash and tmux files are skipped, and so is fzf. It overwrites any existing `~/.vimrc` and `~/.config/starship.toml`.

1. Install Git (2.37+) and Vim, if you don't have them, and the Nerd Font that Windows Terminal will use:

   ```powershell
   winget install --id Git.Git -e
   winget install --id vim.vim -e
   winget install --id DEVCOM.JetBrainsMonoNerdFont -e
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

chezmoi only sets the default font in Windows Terminal's settings, and leaves the rest alone. If Windows Terminal has never been opened on the machine, open it once and run `chezmoi apply` again.

### Machine-specific settings

Shared git settings live in `~/.config/git/config`. `~/.gitconfig` belongs to the machine: chezmoi creates it if it's missing, but never changes it, and its settings win. Set your identity there:

```sh
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

Claude Code's preferences for every project are in `~/.claude/CLAUDE.md`, which overwrites any existing one.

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
