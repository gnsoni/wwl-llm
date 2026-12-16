#Requires -Version 5.1
<#
.SYNOPSIS
 Downloads curated upstream agent skills into a master Copilot skills repository.
.EXAMPLE
 .\Install-CopilotSkills.ps1 -Destination . -WhatIf
 .\Install-CopilotSkills.ps1 -Destination .
 .\Install-CopilotSkills.ps1 -Destination . -IncludeExtended
 .\Install-CopilotSkills.ps1 -Destination . -Force
.NOTES
 Requires Git on PATH. Downloads from public GitHub repositories. Does not execute upstream scripts.
 Run at the ROOT of your master skills repository, not at the consuming project's .github/skills submodule.

 to overcome path too long, we need to set below git parameter.
 git config --global core.longpaths true

#>
[CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
param(
    [string]$Destination = '.',
    [switch]$IncludeExtended,
    [switch]$Force,
    [string]$DotnetRef = 'main',
    [string]$TypescriptRef = 'main',
    [string]$AwesomeRef = 'main'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw 'Git is required and must be available on PATH.'
}

$targetRoot = [System.IO.Path]::GetFullPath($Destination)
if (-not (Test-Path -LiteralPath $targetRoot -PathType Container)) {
    if ($PSCmdlet.ShouldProcess($targetRoot, 'Create destination directory')) {
        New-Item -ItemType Directory -Path $targetRoot -Force | Out-Null
    }
}

# Plugin names are upstream directory names. Every valid SKILL.md in a selected plugin is imported.
# Default profile: general .NET, build, testing, ASP.NET Core, and TypeScript.
# Extended profile: NuGet, EF Core/data, diagnostics, framework upgrades, advanced .NET.
$dotnetPlugins = @('dotnet', 'dotnet-msbuild', 'dotnet-test', 'dotnet-aspnetcore')
if ($IncludeExtended) {
    $dotnetPlugins += @('dotnet-nuget', 'dotnet-data', 'dotnet-diag', 'dotnet-upgrade', 'dotnet-advanced')
}

# These are actual upstream skill directory names, not generated placeholders.
$awesomeSkills = @('conventional-commit', 'conventional-branch', 'codeql')
if ($IncludeExtended) {
    $awesomeSkills += @('dotnet-best-practices', 'dotnet-design-pattern-review', 'ef-core', 'create-github-action-workflow-specification')
}

$repositories = @(
    @{ Key = 'dotnet'; Url = 'https://github.com/dotnet/skills.git'; Ref = $DotnetRef },
    @{ Key = 'typescript'; Url = 'https://github.com/microsoft/typescript-skills.git'; Ref = $TypescriptRef },
    @{ Key = 'awesome'; Url = 'https://github.com/github/awesome-copilot.git'; Ref = $AwesomeRef }
)

function Get-RelativePath {
    param([string]$Root, [string]$FullPath)
    $rootUri = [Uri](([System.IO.Path]::GetFullPath($Root).TrimEnd([char]'\\', [char]'/')) + [System.IO.Path]::DirectorySeparatorChar)
    $fileUri = [Uri]([System.IO.Path]::GetFullPath($FullPath))
    return [Uri]::UnescapeDataString($rootUri.MakeRelativeUri($fileUri).ToString()).Replace('/', [System.IO.Path]::DirectorySeparatorChar)
}

function Copy-Skill {
    param([string]$Source, [string]$Name, [string]$Origin, [string]$Revision)
    $skillFile = Join-Path $Source 'SKILL.md'
    if (-not (Test-Path -LiteralPath $skillFile -PathType Leaf)) { return }
    $header = Get-Content -LiteralPath $skillFile -TotalCount 25 -ErrorAction Stop
    if (-not ($header -match '^name:\s*\S+').Count -or -not ($header -match '^description:\s*\S+').Count) {
        Write-Warning "Skipping invalid skill metadata: $Source"
        return
    }
    if ($Name -notmatch '^[a-z0-9]+(-[a-z0-9]+)*$') {
        Write-Warning "Skipping invalid directory name: $Name"
        return
    }
    $dest = Join-Path $targetRoot $Name
    if (Test-Path -LiteralPath $dest) {
        if (-not $Force) {
            Write-Warning "Already exists (skipped): $Name. Use -Force to replace it."
            return
        }
    }
    if ($PSCmdlet.ShouldProcess($dest, "Install $Origin at $Revision")) {
        # Stage before replacing to avoid leaving partial copies.
        $stage = Join-Path $targetRoot ('.skill-stage-' + [guid]::NewGuid().ToString('N'))
        try {
            Copy-Item -LiteralPath $Source -Destination $stage -Recurse -Force -ErrorAction Stop
            if (Test-Path -LiteralPath $dest) { Remove-Item -LiteralPath $dest -Recurse -Force }
            Move-Item -LiteralPath $stage -Destination $dest -ErrorAction Stop
            $script:installed += [pscustomobject]@{ Skill = $Name; Source = $Origin; Revision = $Revision }
            Write-Host "Installed: $Name" -ForegroundColor Green
        }
        finally {
            if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
        }
    }
}

$installed = @()
$tempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ('copilot-skills-' + [guid]::NewGuid().ToString('N'))
try {
    # WhatIf performs no downloads or filesystem changes.
    if ($WhatIfPreference) {
        Write-Host 'WhatIf: would clone the three upstream repositories and install:'
        Write-Host ('  .NET plugins: ' + ($dotnetPlugins -join ', '))
        Write-Host '  TypeScript: all skills in plugins/typescript/skills'
        Write-Host ('  Awesome Copilot: ' + ($awesomeSkills -join ', '))
        Write-Host "  Destination: $targetRoot"
        return
    }
    New-Item -ItemType Directory -Path $tempRoot -Force | Out-Null
    foreach ($repo in $repositories) {
        $checkout = Join-Path $tempRoot $repo.Key
        Write-Host "Cloning $($repo.Url) ($($repo.Ref)) ..." -ForegroundColor Cyan
        & git clone --quiet --depth 1 --branch $repo.Ref -- $repo.Url $checkout
        if ($LASTEXITCODE -ne 0) { throw "Git clone failed for $($repo.Url) ref $($repo.Ref)" }
        $revision = (& git -C $checkout rev-parse HEAD).Trim()
        if ($LASTEXITCODE -ne 0) { throw "Cannot determine revision for $($repo.Key)" }
        if ($repo.Key -eq 'dotnet') {
            foreach ($plugin in $dotnetPlugins) {
                $skillsDir = Join-Path $checkout "plugins/$plugin/skills"
                if (-not (Test-Path -LiteralPath $skillsDir)) {
                    Write-Warning "Upstream plugin has no skills directory: $plugin"
                    continue
                }
                foreach ($folder in (Get-ChildItem -LiteralPath $skillsDir -Directory | Sort-Object Name)) {
                    Copy-Skill -Source $folder.FullName -Name $folder.Name -Origin "dotnet/skills:plugins/$plugin/skills/$($folder.Name)" -Revision $revision
                }
            }
        }
        elseif ($repo.Key -eq 'typescript') {
            $skillsDir = Join-Path $checkout 'plugins/typescript/skills'
            if (-not (Test-Path -LiteralPath $skillsDir)) {
                Write-Warning 'TypeScript upstream skill directory missing.'
                continue
            }
            foreach ($folder in (Get-ChildItem -LiteralPath $skillsDir -Directory | Sort-Object Name)) {
                Copy-Skill -Source $folder.FullName -Name $folder.Name -Origin "microsoft/typescript-skills:plugins/typescript/skills/$($folder.Name)" -Revision $revision
            }
        }
        elseif ($repo.Key -eq 'awesome') {
            foreach ($name in $awesomeSkills) {
                $source = Join-Path $checkout "skills/$name"
                if (-not (Test-Path -LiteralPath $source)) {
                    Write-Warning "Upstream Awesome Copilot skill not found: $name"
                    continue
                }
                Copy-Skill -Source $source -Name $name -Origin "github/awesome-copilot:skills/$name" -Revision $revision
            }
        }
    }
    if ($installed.Count -gt 0) {
        $manifest = Join-Path $targetRoot 'UPSTREAM-SKILLS.json'
        if ($PSCmdlet.ShouldProcess($manifest, 'Write provenance manifest')) {
            $installed | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath $manifest -Encoding UTF8
        }
    }
    Write-Host "Completed. Installed $($installed.Count) skills into $targetRoot" -ForegroundColor Cyan
    Write-Host 'Review SKILL.md and bundled scripts before committing or using them.'
    Write-Host 'For ASP.NET MVC 5, Angular, PowerShell, Bash and FFmpeg, add reviewed custom skills separately.'
}
finally {
    if (Test-Path -LiteralPath $tempRoot) {
        Remove-Item -LiteralPath $tempRoot -Recurse -Force -ErrorAction SilentlyContinue
    }
}