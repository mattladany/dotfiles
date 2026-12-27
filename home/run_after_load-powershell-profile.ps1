# Runs after every `chezmoi apply` on Windows.
#
# PowerShell's own profiles live in Documents, which OneDrive or a policy may
# have moved, so chezmoi can't manage them by path. Instead, add one line to
# each that loads ~/.config/powershell/profile.ps1, and leave the rest alone.

$ErrorActionPreference = 'Stop'

$documents = [Environment]::GetFolderPath('MyDocuments')
if (-not $documents) { throw 'Could not find the Documents folder' }

$marker = '.config\powershell\profile.ps1'
# OneDrive may sync this line to a PC without the dotfiles, hence the Test-Path
$line = 'if (Test-Path "$env:USERPROFILE\{0}") {{ . "$env:USERPROFILE\{0}" }}  # added by chezmoi' -f $marker

# Windows PowerShell 5.1, then PowerShell 7 (even if it isn't installed yet)
foreach ($folder in 'WindowsPowerShell', 'PowerShell') {
    $path = [IO.Path]::Combine($documents, $folder, 'Microsoft.PowerShell_profile.ps1')
    $content = ''
    $encoding = New-Object Text.UTF8Encoding $false

    if (Test-Path -LiteralPath $path) {
        # Append in the file's own encoding: 5.1's `>` writes UTF-16
        $reader = New-Object IO.StreamReader $path, $encoding, $true
        try {
            $content = $reader.ReadToEnd()
            $encoding = $reader.CurrentEncoding
        } finally {
            $reader.Dispose()
        }
        if ($content.Contains($marker)) { continue }
    }

    New-Item -ItemType Directory -Force -Path (Split-Path $path) | Out-Null
    $separator = if ($content -and -not $content.EndsWith("`n")) { "`r`n" } else { '' }
    [IO.File]::AppendAllText($path, "$separator$line`r`n", $encoding)
    Write-Host "Added a line to $path to load ~/$($marker.Replace('\', '/'))"
}
