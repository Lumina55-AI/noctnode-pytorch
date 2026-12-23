<p align="center">
  <img src="./icon.svg" alt="PyTorch" width="64" height="64">
</p>

<h1 align="center">NoctNode PyTorch</h1>

<p align="center">使用 PyTorch、torchvision 和完整 CUDA Toolkit 在 NVIDIA GPU 上训练模型或运行推理。</p>

| 镜像版本 | 深度学习框架 | CUDA Toolkit（含 `nvcc`） | 最低驱动 |
| --- | --- | --- | --- |
| `2.15.0-py312-cuda13.2-ubuntu24.04-r4` | PyTorch 2.15.0 · torchvision 0.29.2 | 完整 CUDA Toolkit 13.2.1（含 `nvcc`） | NVIDIA R595+（推荐） |
| `2.11.0-py312-cuda12.8-ubuntu24.04-r2` | PyTorch 2.11.0 · torchvision 0.26.0 | 完整 CUDA Toolkit 12.8.2（含 `nvcc`） | NVIDIA R570+ |

两个版本均基于 Ubuntu 24.04（x86-64）和 Python 3.12，包含位于 `/usr/local/cuda/bin` 的**完整 CUDA Toolkit 与 `nvcc`**、GCC/G++、Git、`curl`、`wget`、Vim、nano、`tmux`、`jq`、`htop`、`nvtop` 及常用网络与 DNS 工具。数据集和模型权重需自备；PyTorch Hub 默认复用数据盘上的 `~/.cache/torch` 缓存。

创建实例时选择 **GPU** 套餐，在「预装环境与应用」中选择 **PyTorch**，按上表选择对应版本。实例运行后，打开网页终端或通过 SSH 登录。

## 在 GPU 上运行矩阵乘法

先检查框架版本，再在第一张可见 GPU 上执行一次小型矩阵乘法。示例无需联网。

```bash
python - <<'PY'
import torch
import torchvision

print("PyTorch", torch.__version__, "torchvision", torchvision.__version__)
print("CUDA build", torch.version.cuda)
if not torch.cuda.is_available():
    raise SystemExit("No CUDA device available")
print("GPU count", torch.cuda.device_count())
print("GPU 0", torch.cuda.get_device_name(0))
x = torch.tensor([[2.0, 3.0]], device="cuda:0")
result = x @ x.T
print(result.device, result.item())
PY
```

最后一行应为 `cuda:0 13.0`，说明计算确实在 GPU 上完成。多卡实例可将 `GPU count` 与创建时选择的卡数核对。

## 常见问题

**`torch.cuda.is_available()` 返回 `False`？** 先运行 `nvidia-smi` 检查显卡是否可见。若显卡可见，请在新终端使用预装 Python 重新执行示例。

**需要安装额外依赖或编译扩展？** 系统 Python 保留 `externally-managed-environment` 保护。在 `/home/work` 的项目目录下执行 `python -m venv --system-site-packages .venv && source .venv/bin/activate` 复用预装的 PyTorch，再用 `python -m pip install` 装包。编译 CUDA 扩展找不到 `nvcc` 时，先执行 `export PATH="/usr/local/cuda/bin:$PATH"`。

**出现 `CUDA out of memory`？** 先减小批量大小或输入分辨率，选套餐时留意每张卡的可用显存。

> 请将文件保存在 `/home/work`，销毁实例前先备份到实例外。关闭终端后，运行中的实例仍会计费。
