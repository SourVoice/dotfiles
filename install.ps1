<#
.SYNOPSIS
    Links this dotfiles checkout into the current user's profile.

.DESCRIPTION
    Directories are linked with junctions. Junctions never require elevation.

    Files are linked with symbolic links when the current process is allowed to
    create them, and with hard links otherwise. Windows only grants
    SeCreateSymbolicLinkPrivilege to elevated processes, or to non-elevated
    processes once Developer Mode is enabled; hard links need no privilege but
    require the checkout and the profile to be on the same volume.

    Neovim on Windows reads its configuration from %LOCALAPPDATA%\nvim instead of
    ~/.config/nvim, so that directory is linked to the checkout as well.
#>

$ErrorActionPreference = 'Stop'

$dotfilesRoot = $PSScriptRoot
$backupRoot   = Join-Path $HOME 'dotfiles_old'

# The installer links itself into $HOME, so the copy that ends up there cannot
# be used to locate the checkout. Refuse to run it rather than build junctions
# that point back into the profile.
if ($dotfilesRoot.TrimEnd('\') -eq $HOME.TrimEnd('\')) {
    throw "Run install.ps1 from the dotfiles checkout, not from the linked copy in '$HOME'."
}

$relativePaths = @(
    '.vim'
    '.config/nvim'
    'vscode'
    '.bash_profile'
    '.bash_prompt'
    '.bashrc'
    '.gitconfig'
    '.vimrc'
    '.tmux.conf'
    '.zshrc'
    'install.sh'
    'install.ps1'
)

function Test-SymbolicLinkSupport {
    $probeRoot = Join-Path ([System.IO.Path]::GetTempPath()) "dotfiles-probe-$([guid]::NewGuid().ToString('N'))"
    $probeTarget = Join-Path $probeRoot 'target.txt'

    try {
        New-Item -ItemType Directory -Path $probeRoot -Force | Out-Null
        Set-Content -LiteralPath $probeTarget -Value 'probe'
        New-Item -ItemType SymbolicLink -Path (Join-Path $probeRoot 'link.txt') -Target $probeTarget -ErrorAction Stop | Out-Null
        return $true
    }
    catch {
        return $false
    }
    finally {
        Remove-Item -LiteralPath $probeRoot -Recurse -Force -ErrorAction SilentlyContinue
    }
}

function Remove-TemporaryLink {
    param(
        [string] $LiteralPath,
        [bool]   $IsDirectory
    )

    if (-not (Test-Path -LiteralPath $LiteralPath)) {
        return
    }

    if ($IsDirectory) {
        # Directory.Delete removes the reparse point itself. Remove-Item -Recurse
        # on a junction would delete the contents of the *target*.
        [System.IO.Directory]::Delete($LiteralPath, $false)
    }
    else {
        [System.IO.File]::Delete($LiteralPath)
    }
}

function Install-DotfileLink {
    param(
        [string] $SourcePath,
        [string] $DestinationPath,
        [string] $BackupRelativePath
    )

    if (-not (Test-Path -LiteralPath $SourcePath)) {
        throw "Source path not found: $SourcePath"
    }

    New-Item -ItemType Directory -Path (Split-Path -Parent $DestinationPath) -Force | Out-Null

    $temporaryPath = "$DestinationPath.dotfiles-$([guid]::NewGuid().ToString('N'))"
    $backedUpPath  = $null
    $isDirectory   = Test-Path -LiteralPath $SourcePath -PathType Container

    try {
        if ($isDirectory) {
            New-Item -ItemType Junction -Path $temporaryPath -Target $SourcePath | Out-Null
            $linkKind = 'junction'
        }
        elseif ($canCreateSymbolicLinks) {
            New-Item -ItemType SymbolicLink -Path $temporaryPath -Target $SourcePath | Out-Null
            $linkKind = 'symbolic link'
        }
        else {
            if ([System.IO.Path]::GetPathRoot($SourcePath) -ne [System.IO.Path]::GetPathRoot($DestinationPath)) {
                throw "Cannot create a hard link because '$SourcePath' and '$DestinationPath' are on different volumes. Enable Developer Mode or run this script from an elevated PowerShell session so symbolic links can be created."
            }

            New-Item -ItemType HardLink -Path $temporaryPath -Target $SourcePath | Out-Null
            $linkKind = 'hard link'
        }

        $existingItem = Get-Item -LiteralPath $DestinationPath -Force -ErrorAction SilentlyContinue
        if ($null -ne $existingItem) {
            $backupPath   = Join-Path $backupRoot $BackupRelativePath
            $backupParent = Split-Path -Parent $backupPath
            New-Item -ItemType Directory -Path $backupParent -Force | Out-Null

            if (Test-Path -LiteralPath $backupPath) {
                $backupPath = "$backupPath.$(Get-Date -Format 'yyyyMMdd-HHmmssfff')"
            }

            Move-Item -LiteralPath $DestinationPath -Destination $backupPath
            $backedUpPath = $backupPath
            Write-Host "Backed up $DestinationPath to $backupPath"
        }

        Move-Item -LiteralPath $temporaryPath -Destination $DestinationPath
        Write-Host "Linked $DestinationPath -> $SourcePath ($linkKind)"
    }
    catch {
        $failure = $_.Exception.Message

        try {
            Remove-TemporaryLink -LiteralPath $temporaryPath -IsDirectory $isDirectory
        }
        catch {
            # Leaving a temporary link behind is harmless; report the real error.
        }

        if ($null -ne $backedUpPath -and -not (Test-Path -LiteralPath $DestinationPath)) {
            try {
                Move-Item -LiteralPath $backedUpPath -Destination $DestinationPath
                Write-Host "Restored $DestinationPath from $backedUpPath"
            }
            catch {
                Write-Warning "Could not restore the backup at '$backedUpPath'."
            }
        }

        throw "Failed to install '$BackupRelativePath': $failure"
    }
}

$canCreateSymbolicLinks = Test-SymbolicLinkSupport

if ($canCreateSymbolicLinks) {
    Write-Host 'Files will be linked with symbolic links.'
}
else {
    Write-Host 'Symbolic links are not permitted for this process (Developer Mode is off and the session is not elevated). Files will be linked with hard links instead.'
}

foreach ($relativePath in $relativePaths) {
    Install-DotfileLink `
        -SourcePath (Join-Path $dotfilesRoot $relativePath) `
        -DestinationPath (Join-Path $HOME $relativePath) `
        -BackupRelativePath $relativePath
}

# Neovim on Windows looks for its configuration in %LOCALAPPDATA%\nvim, so link
# the checkout there as well; otherwise .config/nvim is never loaded.
$nvimConfigSource = Join-Path $dotfilesRoot '.config/nvim'
if ($env:LOCALAPPDATA -and (Test-Path -LiteralPath $nvimConfigSource)) {
    Install-DotfileLink `
        -SourcePath $nvimConfigSource `
        -DestinationPath (Join-Path $env:LOCALAPPDATA 'nvim') `
        -BackupRelativePath 'nvim'
}

Write-Host 'Dotfiles installation complete.'
