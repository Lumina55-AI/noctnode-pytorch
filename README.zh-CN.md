<p align="center">
  <img src="./icon.svg" alt="PyTorch" width="64" height="64">
</p>

<h1 align="center">NoctNode PyTorch</h1>

<p align="center">使用 PyTorch 2.15.0 和 torchvision 0.29.2 训练模型或运行推理。</p>

<p align="center">
  <a href="https://console.noctnode.com/instances/new?kind=gpu">创建实例</a> ·
  <a href="https://github.com/Lumina55-AI/noctnode-pytorch/pkgs/container/noctnode-pytorch">镜像包</a> ·
  <a href="https://docs.noctnode.com/guide/environments">配置指南</a> ·
  <a href="./README.md">English</a>
</p>

适合张量计算、计算机视觉和 CUDA 扩展开发。镜像基于 [NoctNode CUDA](https://github.com/Lumina55-AI/noctnode-cuda)，已包含编译器。请自行准备数据集和模型权重。

| 环境 | 当前版本 |
| --- | --- |
| 运行平台 | Ubuntu 24.04 · x86-64 · GPU |
| 深度学习框架 | PyTorch 2.15.0、torchvision 0.29.2 |
| 开发环境 | Python 3.12、CUDA 13.2.1、`nvcc`、pip、venv |
| GPU 计算能力 | 8.0、8.6、8.9、9.0、10.0、10.3、12.0 |
| 平台驱动要求 | 宿主机 NVIDIA 驱动分支 R595 或更高 |

```bash
docker pull ghcr.io/lumina55-ai/noctnode-pytorch:2.15.0-py312-cuda13.2-ubuntu24.04-r2
```

## 在 NoctNode 上运行

1. 选择 **GPU** 套餐和区域，在 **预装环境与应用** 中选择 **PyTorch**，核对上方的镜像版本。
2. 确认小时价和磁盘容量后创建实例。首次启动可能需要等待镜像下载。
3. 实例进入运行状态后，通过 [SSH 或网页终端](https://docs.noctnode.com/guide/ssh) 登录，执行下面的示例。

### 在 GPU 上运行矩阵乘法

先检查框架版本，再在第一张可见的 GPU 上执行一次小型矩阵乘法。示例无需模型权重，也不需要联网。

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

> **保存成果**　将文件放在 `/home/work`，并在[销毁实例](https://docs.noctnode.com/guide/instances)前把需要保留的内容备份到实例外。关闭终端后，运行中的实例仍会计费。

## 在本地使用 Docker

在本机使用 GPU 时，宿主机还需要兼容的 NVIDIA 驱动和 NVIDIA Container Toolkit。

```bash
docker run --rm --platform linux/amd64 --entrypoint python \
  ghcr.io/lumina55-ai/noctnode-pytorch:2.15.0-py312-cuda13.2-ubuntu24.04-r2 \
  -c 'import torch, torchvision; print(torch.__version__, torchvision.__version__, torch.version.cuda)'
```

下面的命令无需 GPU 即可查看框架版本。在有 NVIDIA GPU 的本地宿主机上，用下面的命令验证相同的计算。

```bash
docker run --rm --platform linux/amd64 --gpus all \
  ghcr.io/lumina55-ai/noctnode-pytorch:2.15.0-py312-cuda13.2-ubuntu24.04-r2 \
  python -c 'import torch; x = torch.tensor([[2., 3.]], device="cuda:0"); print(x.device, (x @ x.T).item())'
```

## 常见问题

**`torch.cuda.is_available()` 返回 `False`**

先确认选的是 GPU 套餐。本机使用 Docker 时检查宿主机驱动和 `--gpus all` 参数。`torch.version.cuda` 只表示框架构建时所用的 CUDA 版本。

**新建虚拟环境后无法导入 `torch`**

普通虚拟环境会隔离系统包。想在新环境中复用预装框架，先执行 `python -m venv --system-site-packages .venv`，再执行 `source .venv/bin/activate`。

**出现 `CUDA out of memory`**

先减小批量大小或输入分辨率。选套餐时留意每张卡的可用显存。

## 构建与发布

在仓库根目录使用 [Dockerfile](./Dockerfile) 构建镜像，然后检查本地版本。

```bash
docker build --platform linux/amd64 -t noctnode-pytorch:local .
docker run --rm --entrypoint python noctnode-pytorch:local -c 'import torch, torchvision; print(torch.version.cuda)'
```

发布新版本时，在 [template.json](./template.json) 的 `versions` 数组首位添加新标签，同步更新 Dockerfile 和中英文说明。在 [Actions](https://github.com/Lumina55-AI/noctnode-pytorch/actions/workflows/publish.yml) 中选择 `main` 分支运行 [Publish image](./.github/workflows/publish.yml)。工作流需要对应 GHCR 包的 **Write** 权限。已发布的标签不可覆盖。
