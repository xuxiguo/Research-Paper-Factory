# setup.ps1 — First-time setup for Research Paper Factory
# Detects paths and updates Workflow-Manager with your local configuration

param(
    [string]$GitHubUrl
)

$repoRoot = Split-Path $PSScriptRoot -Parent
$agentsDir = Join-Path $repoRoot "agents"
$vsCodeDir = Join-Path $env:APPDATA "Code\User\prompts"

Write-Host "`n=== Research Paper Factory — Setup ===" -ForegroundColor Cyan
Write-Host "Repository root: $repoRoot"
Write-Host "Agents directory: $agentsDir"
Write-Host "VS Code prompts: $vsCodeDir"

# Detect GitHub URL from git remote
if (-not $GitHubUrl) {
    try {
        $GitHubUrl = git -C $repoRoot remote get-url origin 2>$null
    } catch {}
}
if ($GitHubUrl) {
    Write-Host "GitHub URL: $GitHubUrl"
} else {
    Write-Host "GitHub URL: (not detected — set manually in Workflow-Manager)" -ForegroundColor Yellow
    $GitHubUrl = "{YOUR_GITHUB_URL}"
}

# Update Workflow-Manager with detected paths
$wmFile = Join-Path $agentsDir "Workflow-Manager.agent.md"
if (Test-Path $wmFile) {
    $content = Get-Content $wmFile -Raw
    $content = $content.Replace("{REPO_ROOT}", $repoRoot)
    $content = $content.Replace("{Your local clone of this repository}", $repoRoot)
    $content = $content.Replace("{Your GitHub repository URL}", $GitHubUrl)
    Set-Content $wmFile $content -Encoding UTF8
    Write-Host "`nUpdated Workflow-Manager.agent.md with local paths." -ForegroundColor Green
} else {
    Write-Host "Warning: Workflow-Manager.agent.md not found at $wmFile" -ForegroundColor Yellow
}

# Deploy agents to VS Code
Write-Host "`nDeploying agents to VS Code..."
if (-not (Test-Path $vsCodeDir)) {
    New-Item -ItemType Directory -Path $vsCodeDir -Force | Out-Null
}
$files = Get-ChildItem $agentsDir -File
foreach ($f in $files) {
    Copy-Item $f.FullName -Destination $vsCodeDir -Force
}
Write-Host "Deployed $($files.Count) files to $vsCodeDir" -ForegroundColor Green

Write-Host "`n=== Setup Complete! ===" -ForegroundColor Cyan
Write-Host "You can now use @Strategist, @DA-Conductor, @PW-Editor, etc. in VS Code Copilot Chat."
Write-Host "Use @Workflow-Manager to manage and update agents with natural language.`n"
