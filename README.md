<p align="center">
  <img src="./icon.svg" alt="PyTorch" width="64" height="64">
</p>

<h1 align="center">NoctNode PyTorch</h1>

<p align="center">Train and run inference with PyTorch 2.15.0 and torchvision 0.29.2.</p>

<p align="center">
  <a href="https://console.noctnode.com/instances/new?kind=gpu">Create instance</a> ·
  <a href="https://github.com/Lumina55-AI/noctnode-pytorch/pkgs/container/noctnode-pytorch">GHCR</a> ·
  <a href="https://docs.noctnode.com/en/guide/environments">Guide</a> ·
  <a href="./README.zh-CN.md">简体中文</a>
</p>

Use this image for tensor workloads, computer vision, and CUDA extensions. It builds on [NoctNode CUDA](https://github.com/Lumina55-AI/noctnode-cuda) and includes the compiler. Bring your own datasets and model weights.

| Environment | Included in this release |
| --- | --- |
| Platform | Ubuntu 24.04 · x86-64 · GPU |
| Framework | PyTorch 2.15.0 · torchvision 0.29.2 |
| Toolchain | Python 3.12 · CUDA 13.2.1 · `nvcc` · pip · venv |
| GPU targets | Compute capability 8.0, 8.6, 8.9, 9.0, 10.0, 10.3, 12.0 |
| Host driver | NVIDIA R595 or newer on the host |

```bash
docker pull ghcr.io/lumina55-ai/noctnode-pytorch:2.15.0-py312-cuda13.2-ubuntu24.04-r2
```

## Run on NoctNode

1. Choose a **GPU** plan and region. In **Preinstalled environment**, select **PyTorch** and check the version against the tag above.
2. Review the hourly price and disk size before creating the instance. The first launch may take longer while the image downloads.
3. Once the instance is running, connect by [SSH or web terminal](https://docs.noctnode.com/en/guide/ssh) and run the example below.

### Run a matrix multiplication on the GPU

Check the installed libraries and run a tiny calculation on the first visible GPU. This example needs no model weights or network access.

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

The final line should read `cuda:0 13.0`. It confirms that PyTorch executed the operation on the GPU. On a multi-GPU instance, compare `GPU count` with the number of cards you selected.

> **Keep your work.** Save files under `/home/work` and copy anything you need off the instance before [destroying it](https://docs.noctnode.com/en/guide/instances). Closing your terminal leaves the instance running and billable.

## Run with Docker

For GPU access, the host needs a compatible NVIDIA driver and the NVIDIA Container Toolkit.

```bash
docker run --rm --platform linux/amd64 --entrypoint python \
  ghcr.io/lumina55-ai/noctnode-pytorch:2.15.0-py312-cuda13.2-ubuntu24.04-r2 \
  -c 'import torch, torchvision; print(torch.__version__, torchvision.__version__, torch.version.cuda)'
```

This command checks the installed packages without a GPU. To check GPU execution on a local NVIDIA host, run the same calculation in Docker.

```bash
docker run --rm --platform linux/amd64 --gpus all \
  ghcr.io/lumina55-ai/noctnode-pytorch:2.15.0-py312-cuda13.2-ubuntu24.04-r2 \
  python -c 'import torch; x = torch.tensor([[2., 3.]], device="cuda:0"); print(x.device, (x @ x.T).item())'
```

## Troubleshooting

**`torch.cuda.is_available()` returns `False`**

Confirm you selected a GPU plan. In Docker, check the host driver and GPU access with `--gpus all`. `torch.version.cuda` only tells you which CUDA version the library was built against.

**A new virtual environment cannot import `torch`**

A standard virtual environment isolates system packages. To reuse this image’s libraries in a new environment, run `python -m venv --system-site-packages .venv` followed by `source .venv/bin/activate`.

**CUDA runs out of memory**

Start with a smaller batch or input resolution. Check the memory available on each card when choosing a plan.

## Build and publish

From the repository root, build the [Dockerfile](./Dockerfile) and check the local image.

```bash
docker build --platform linux/amd64 -t noctnode-pytorch:local .
docker run --rm --entrypoint python noctnode-pytorch:local -c 'import torch, torchvision; print(torch.version.cuda)'
```

To publish a release, add a new tag at the start of `versions` in [template.json](./template.json). Update the Dockerfile and both READMEs to match. Run [Publish image](./.github/workflows/publish.yml) from the [Actions tab](https://github.com/Lumina55-AI/noctnode-pytorch/actions/workflows/publish.yml) on `main`. The workflow needs **Write** access to the matching GHCR package. Published tags stay immutable.
