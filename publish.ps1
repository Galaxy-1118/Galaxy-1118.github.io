# 一键发布：git add → commit → push
# 用法：.\publish.cmd "这次改了什么"

param(
    [Parameter(Position = 0, ValueFromRemainingArguments = $true)]
    [string[]] $MessageParts
)

$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $repo

$message = if ($MessageParts) { $MessageParts -join ' ' } else { "更新博客 $(Get-Date -Format 'yyyy-MM-dd HH:mm')" }

function Find-Git {
    $candidates = @(
        'D:\Deepseek Harness\tools\MinGit\cmd\git.exe',
        (Join-Path $env:ProgramFiles 'Git\cmd\git.exe'),
        (Join-Path ${env:ProgramFiles(x86)} 'Git\cmd\git.exe')
    )
    foreach ($c in $candidates) {
        if ($c -and (Test-Path $c)) { return $c }
    }
    $cmd = Get-Command git -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    return $null
}

$git = Find-Git
if (-not $git) {
    Write-Host '找不到 Git。请安装 Git for Windows，或确认便携版 MinGit 仍在 D:\Deepseek Harness\tools\MinGit。' -ForegroundColor Red
    exit 1
}

$gitArgs = @()
if ($git -match 'MinGit') {
    $minigitRoot = Split-Path (Split-Path $git -Parent) -Parent
    $ca = Join-Path $minigitRoot 'ucrt64\etc\ssl\certs\ca-bundle.crt'
    if (Test-Path $ca) {
        $gitArgs += @('-c', 'http.sslBackend=openssl', '-c', "http.sslCAInfo=$ca")
    }
}

# 让 git 使用 gh 的登录凭据（只需配置一次）
$gh = 'D:\Deepseek Harness\tools\gh\bin\gh.exe'
if (Test-Path $gh) {
    $helper = & $git @gitArgs config --local --get 'credential.https://github.com.helper' 2>$null
    if (-not $helper) {
        $ghPath = $gh -replace '\\', '/'
        & $git @gitArgs config --local 'credential.https://github.com.helper' "!`"$ghPath`" auth git-credential"
    }
}

Write-Host '==> 检查改动' -ForegroundColor Cyan
& $git @gitArgs add -A
if ($LASTEXITCODE -ne 0) { throw 'git add 失败' }

& $git @gitArgs diff --cached --quiet
if ($LASTEXITCODE -eq 0) {
    Write-Host '没有需要提交的改动。' -ForegroundColor Yellow
} else {
    Write-Host "==> 提交：$message" -ForegroundColor Cyan
    & $git @gitArgs commit -m $message
    if ($LASTEXITCODE -ne 0) { throw 'git commit 失败' }
}

Write-Host '==> 推送到 GitHub' -ForegroundColor Cyan
& $git @gitArgs push -u origin main
if ($LASTEXITCODE -ne 0) {
    Write-Host '推送失败。请检查网络，或重新运行 gh auth login 登录后再试。' -ForegroundColor Red
    exit 1
}

Write-Host ''
Write-Host '已推送。GitHub Actions 正在构建部署，通常 1～3 分钟后上线。' -ForegroundColor Green
Write-Host '查看进度：https://github.com/Galaxy-1118/Galaxy-1118.github.io/actions' -ForegroundColor Green
Write-Host '博客地址：https://galaxy-1118.github.io' -ForegroundColor Green
