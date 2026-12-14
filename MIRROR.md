# DeepSeek-V4.1-Flash-1214 · GitHub 镜像仓库

本仓库是 **DeepSeek-V4.1-Flash-1214** 官方发布的**代码与元数据镜像**（非权重镜像），
内容取自 ModelScope 官方仓库 `deepseek-ai/DeepSeek-V4.1-Flash-1214`，
快照提交 `75a579cd8e242398f328cdafa8b696b67d64d56e`（2026-12-14）。

## 上游

- Hugging Face: <https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214>
- ModelScope: <https://modelscope.cn/models/deepseek-ai/DeepSeek-V4.1-Flash-1214>

## 本仓库包含

| 内容 | 说明 |
|---|---|
| `README.md` | 官方模型卡（原样保留） |
| `LICENSE` | MIT 许可（原样保留） |
| `config.json` / `configuration.json` | 模型结构配置 |
| `model.safetensors.index.json` | 48 个权重分片的完整索引（7.4 MB，已拉取真实文件而非 LFS 指针） |
| `chat_template.jinja` | 官方对话模板 |
| `tokenizer.json` / `tokenizer_config.json` | 分词器文件 |
| `encoding/` | 官方 prompt encoding 参考实现与测试用例 |
| `inference/` | 官方最小推理脚本与示例 |
| `assets/` | 模型卡配图 |

## 本仓库不包含

48 个 `.safetensors` 权重分片（合计约 **484.6 GB**，最大单文件约 101 GB）。
GitHub 单文件硬上限 2 GB、Git LFS 单文件 5 GB，且免费 LFS 配额有限，权重只放在上游。

## 取权重

ModelScope（国内网络更稳）：

```bash
pip install -U modelscope
modelscope download --model deepseek-ai/DeepSeek-V4.1-Flash-1214 --local_dir ./weights
```

或 Hugging Face：

```bash
pip install -U "huggingface_hub[cli]"
hf download deepseek-ai/DeepSeek-V4.1-Flash-1214 --local-dir ./weights
```

本仓库附了两个便捷脚本，本质就是上面的命令，外加把本仓库的配置文件补进权重目录：

```bash
./fetch_weights.sh ./weights        # Linux / macOS
```

```powershell
./fetch_weights.ps1 -OutDir .\weights   # Windows
```

## 许可

上游与权重均为 MIT License，见 `LICENSE`。
