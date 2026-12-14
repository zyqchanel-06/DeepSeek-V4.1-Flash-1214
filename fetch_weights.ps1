# 从 ModelScope 拉取 DeepSeek-V4.1-Flash-1214 权重，并补齐本镜像仓库中的配置/分词器文件。
# 用法: .\fetch_weights.ps1 -OutDir .\weights
param(
    [string]$OutDir = '.\weights'
)

$ErrorActionPreference = 'Stop'
$Here = Split-Path -Parent $MyInvocation.MyCommand.Path

if (-not (Get-Command modelscope -ErrorAction SilentlyContinue)) {
    python -m pip install -U modelscope
}

modelscope download --model deepseek-ai/DeepSeek-V4.1-Flash-1214 --local_dir $OutDir

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
foreach ($f in @('config.json','configuration.json','chat_template.jinja',
                 'tokenizer.json','tokenizer_config.json','model.safetensors.index.json')) {
    $src = Join-Path $Here $f
    $dst = Join-Path $OutDir $f
    if ((Test-Path $src) -and -not (Test-Path $dst)) { Copy-Item $src $dst }
}

Write-Host "权重目录: $OutDir"
