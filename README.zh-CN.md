<p align="center">
  <img src="./icon.svg" alt="PyTorch" width="64" height="64">
</p>

<h1 align="center">NoctNode PyTorch</h1>

<p align="center">使用 PyTorch 和 torchvision 在 NVIDIA GPU 上训练模型、运行视觉推理。</p>

| 环境 | 说明 |
| --- | --- |
| 镜像版本 | `2.15.0-py312-cuda13.2-ubuntu24.04-r2` |
| 运行平台 | Ubuntu 24.04 · x86-64 · GPU |
| 深度学习框架 | PyTorch 2.15.0、torchvision 0.29.2 |
| 开发环境 | Python 3.12、CUDA 13.2.1、`nvcc`、pip、venv |

创建实例时选择 **GPU** 套餐，在「预装环境与应用」中选择 **PyTorch**，核对上表中的版本。实例运行后，打开网页终端或通过 SSH 登录。

## 在 GPU 上运行矩阵乘法

先检查框架版本，再在第一张可见的 GPU 上执行一次小型矩阵乘法。示例无需联网。运行自己的模型时，请另行准备数据集和模型权重。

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

最后一行应为 `cuda:0 13.0`，说明这次计算确实在 GPU 上完成。多卡实例还可以将 `GPU count` 与创建时选择的卡数对照。

## 常见问题

**`torch.cuda.is_available()` 返回 `False`**

先运行 `nvidia-smi` 检查实例能否识别 GPU。如果能看到显卡，请打开新终端，在预装的 Python 环境中重新执行示例。

**新建虚拟环境后无法导入 `torch`**

普通虚拟环境会隔离系统包。想在新环境中复用预装框架，先执行 `python -m venv --system-site-packages .venv`，再执行 `source .venv/bin/activate`。

**出现 `CUDA out of memory`**

先减小批量大小或输入分辨率。选套餐时留意每张卡的可用显存。

> 请将文件保存在 `/home/work`，销毁实例前先备份到实例外。关闭终端后，运行中的实例仍会计费。
