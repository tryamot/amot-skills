# Installs the Amot skills for Claude Code, Codex and OpenCode.
#   powershell -ExecutionPolicy Bypass -File install.ps1 [-Agent claude|codex|opencode|all]
param(
    [ValidateSet("claude", "codex", "opencode", "all")]
    [string]$Agent = "all"
)
$ErrorActionPreference = "Stop"

$source = Join-Path $PSScriptRoot "skills"
$legacy = @("amot-terminal", "amot-portal", "amot-tasks")
$home_ = $env:USERPROFILE
if (-not $home_) { $home_ = $HOME }
$targets = [ordered]@{
    claude   = Join-Path $home_ ".claude\skills"
    codex    = Join-Path $home_ ".agents\skills"
    opencode = Join-Path $home_ ".config\opencode\skills"
}

# True when <folder>\SKILL.md names <name> in its frontmatter.
function Test-AmotSkill([string]$folder, [string]$name) {
    $file = Join-Path $folder "SKILL.md"
    if (-not (Test-Path $file)) { return $false }
    $lines = @(Get-Content $file)
    if ($lines.Count -eq 0 -or $lines[0].Trim() -ne "---") { return $false }
    foreach ($line in $lines | Select-Object -Skip 1) {
        if ($line.Trim() -eq "---") { break }
        if ($line -match '^name:\s*["'']?([^"'']+?)["'']?\s*$' -and $Matches[1] -eq $name) { return $true }
    }
    return $false
}

foreach ($key in $targets.Keys) {
    if ($Agent -ne "all" -and $Agent -ne $key) { continue }
    $dir = $targets[$key]
    New-Item -ItemType Directory -Force $dir | Out-Null
    foreach ($old in $legacy) {
        $folder = Join-Path $dir $old
        if (Test-AmotSkill $folder $old) { Remove-Item -Recurse -Force $folder }
    }
    foreach ($skill in Get-ChildItem -Directory $source) {
        $target = Join-Path $dir $skill.Name
        if (Test-Path $target) {
            if (-not (Test-AmotSkill $target $skill.Name)) {
                Write-Warning "$target is not an Amot skill: left as it is"
                continue
            }
            Remove-Item -Recurse -Force $target
        }
        Copy-Item -Recurse $skill.FullName $target
    }
    Write-Host "$key -> $dir"
}
