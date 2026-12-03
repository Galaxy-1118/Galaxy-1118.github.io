# 一键发布：提交源码 → 生成静态页面 → 推送到 gh-pages → 推送源码到 main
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
    # 注意：不要使用 D:\Deepseek Harness\tools\MinGit 里那份。
    # 它由沙箱下载，被打上低完整性标记，git 无法写入工作区以外的目录，
    # 会报 "could not lock config file .git/config: Permission denied"。
    $candidates = @(
        'C:\Users\75067\MinGit\cmd\git.exe',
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
    Write-Host '找不到 Git。请安装 Git for Windows，或确认 C:\Users\75067\MinGit 还在。' -ForegroundColor Red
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

# 使用 Windows 自带的 OpenSSH（MinGit 自带的 ssh 在部分环境下不可用）
$winSsh = 'C:/Windows/System32/OpenSSH/ssh.exe'
if (Test-Path $winSsh) {
    $env:GIT_SSH = $winSsh
    & $git @gitArgs config --local core.sshCommand $winSsh | Out-Null
}

$node = (Get-Command node -ErrorAction SilentlyContinue).Source
if (-not $node) {
    Write-Host '找不到 Node.js，请先安装 Node.js 20 或更高版本。' -ForegroundColor Red
    exit 1
}
$hexoCli = Join-Path $repo 'node_modules\hexo-cli\bin\hexo'
if (-not (Test-Path $hexoCli)) {
    Write-Host '依赖还没有安装，请先在博客目录运行：npm install' -ForegroundColor Red
    exit 1
}

# 1. 提交源码
Write-Host '==> 1/4 提交源码' -ForegroundColor Cyan
& $git @gitArgs add -A
if ($LASTEXITCODE -ne 0) { throw 'git add 失败' }

& $git @gitArgs diff --cached --quiet
if ($LASTEXITCODE -eq 0) {
    Write-Host '    源码没有变化' -ForegroundColor Yellow
} else {
    & $git @gitArgs commit -m $message
    if ($LASTEXITCODE -ne 0) { throw 'git commit 失败' }
}

# 2. 生成静态页面
Write-Host '==> 2/4 生成静态页面' -ForegroundColor Cyan
& $node $hexoCli clean
if ($LASTEXITCODE -ne 0) { throw 'hexo clean 失败' }
& $node $hexoCli generate
if ($LASTEXITCODE -ne 0) { throw 'hexo generate 失败' }

# 告诉 GitHub Pages 不要用 Jekyll 处理（否则中文路径等会导致构建失败）
New-Item -ItemType File -Path (Join-Path $repo 'public\.nojekyll') -Force | Out-Null

# 3. 部署到 gh-pages 分支
Write-Host '==> 3/4 部署到 gh-pages 分支' -ForegroundColor Cyan
$public = Join-Path $repo 'public'
$deploy = Join-Path $repo '.deploy_git'

if (-not (Test-Path $deploy)) { New-Item -ItemType Directory -Path $deploy | Out-Null }
if (-not (Test-Path (Join-Path $deploy '.git'))) {
    & $git -C $deploy init -b gh-pages | Out-Null
    & $git -C $deploy remote add origin 'git@ssh.github.com:Galaxy-1118/Galaxy-1118.github.io.git'
}
& $git -C $deploy config core.sshCommand $winSsh | Out-Null
& $git -C $deploy config user.name 'Galaxy-1118' | Out-Null
& $git -C $deploy config user.email 'Galaxy-1118@users.noreply.github.com' | Out-Null
& $git -C $deploy config core.autocrlf false | Out-Null

Get-ChildItem $deploy -Force | Where-Object { $_.Name -ne '.git' } | Remove-Item -Recurse -Force
Get-ChildItem $public -Force | Copy-Item -Destination $deploy -Recurse -Force

& $git -C $deploy add -A
if ($LASTEXITCODE -ne 0) { throw '部署目录 git add 失败' }
& $git -C $deploy diff --cached --quiet
if ($LASTEXITCODE -ne 0) {
    & $git -C $deploy commit -m $message
    if ($LASTEXITCODE -ne 0) { throw '部署目录 git commit 失败' }
}
& $git -C $deploy push -f origin HEAD:gh-pages
if ($LASTEXITCODE -ne 0) { throw '推送到 gh-pages 失败' }

# 4. 推送源码
Write-Host '==> 4/4 推送源码到 main' -ForegroundColor Cyan
& $git @gitArgs push -u origin main
if ($LASTEXITCODE -ne 0) { throw '推送到 main 失败' }

Write-Host ''
Write-Host '发布完成。' -ForegroundColor Green
Write-Host 'GitHub Pages 通常 1～2 分钟内更新：https://galaxy-1118.github.io' -ForegroundColor Green
Write-Host '如果页面没变化，按 Ctrl + F5 强制刷新。' -ForegroundColor Green

exit 0
