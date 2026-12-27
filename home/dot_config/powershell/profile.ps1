# PowerShell profile by Matt Ladany
#
# Loaded by a line that chezmoi adds to $PROFILE (see
# home/run_after_load-powershell-profile.ps1). Settings for just one machine
# go in $PROFILE itself, below that line.
#
# Works in Windows PowerShell 5.1 and PowerShell 7. Keep this file ASCII: 5.1
# misreads UTF-8 files that have no BOM.
#
# Functions are global: so that sprof can reload this file from inside a
# function. They're functions because PowerShell aliases can't hold arguments.

# User-installed binaries (chezmoi, Starship, Claude Code, etc.)
$localBin = Join-Path $env:USERPROFILE '.local\bin'
if ((Test-Path $localBin) -and (($env:PATH -split ';').TrimEnd('\') -notcontains $localBin)) {
    $env:PATH = $env:PATH.TrimEnd(';') + ';' + $localBin
}
Remove-Variable localBin

# Default editor, for git, chezmoi edit, etc. Skipped if vim isn't on PATH, so
# chezmoi edit can still fall back to Notepad.
if (Get-Command vim -CommandType Application -ErrorAction SilentlyContinue) {
    $env:EDITOR = 'vim'
    $env:VISUAL = 'vim'
}

################################### Aliases ####################################

# Multi-back traversals (cd.. is built in)
function global:cd.2 { Set-Location ../.. }
function global:cd.3 { Set-Location ../../.. }
function global:cd.4 { Set-Location ../../../.. }
function global:cd.5 { Set-Location ../../../../.. }

# ls preferences
function global:ll { Get-ChildItem @args }
function global:la { Get-ChildItem -Force @args }
function global:lla { Get-ChildItem -Force @args }
function global:lt { Get-ChildItem @args | Sort-Object LastWriteTime }
function global:lh { Get-ChildItem -Force -Path .* }

# Clear
Set-Alias -Scope Global cl Clear-Host
Set-Alias -Scope Global c Clear-Host

# Dotfile aliases (edit the chezmoi source, then apply it to ~)
function global:psprof { chezmoi edit --apply "$env:USERPROFILE\.config\powershell\profile.ps1" }
function global:vimrc { chezmoi edit --apply "$env:USERPROFILE\.vimrc" }
function global:starconf { chezmoi edit --apply "$env:USERPROFILE\.config\starship.toml" }

# Git aliases
function global:gpull { git pull @args }    # pull
function global:gitc { git commit @args }   # commit
function global:gitaa { git add . }         # add all
function global:gits { git status @args }   # status
function global:gpush { git push @args }    # push
function global:gitac {                     # add all and commit
    git add .
    if ($LASTEXITCODE -eq 0) { git commit @args }
}

# Quick way of reloading this file
function global:sprof { . "$env:USERPROFILE\.config\powershell\profile.ps1" }

# Command Prompt: Starship (installed by chezmoi into ~/.local/bin, configured
# in ~/.config/starship.toml). Without it, PowerShell's default prompt stays.
if (Get-Command starship -CommandType Application -ErrorAction SilentlyContinue) {
    Invoke-Expression (& starship init powershell | Out-String)
}
