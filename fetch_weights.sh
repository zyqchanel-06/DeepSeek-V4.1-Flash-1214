#!/usr/bin/env bash
# 从 ModelScope 拉取 DeepSeek-V4.1-Flash-1214 权重，并补齐本镜像仓库中的配置/分词器文件。
# 用法: ./fetch_weights.sh [输出目录，默认 ./weights]
set -euo pipefail

OUT="${1:-./weights}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

command -v modelscope >/dev/null 2>&1 || pip install -U modelscope

modelscope download \
  --model deepseek-ai/DeepSeek-V4.1-Flash-1214 \
  --local_dir "$OUT"

mkdir -p "$OUT"
for f in config.json configuration.json chat_template.jinja \
         tokenizer.json tokenizer_config.json model.safetensors.index.json; do
  if [ -f "$HERE/$f" ] && [ ! -f "$OUT/$f" ]; then
    cp "$HERE/$f" "$OUT/$f"
  fi
done

echo "权重目录: $OUT"
