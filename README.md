<p align="center">
  <img src="./icon.svg" alt="PyTorch" width="64" height="64">
</p>

<h1 align="center">NoctNode PyTorch</h1>

<p align="center">Train models and run computer vision inference on NVIDIA GPUs with PyTorch and torchvision.</p>

| Environment | Details |
| --- | --- |
| Version | `2.15.0-py312-cuda13.2-ubuntu24.04-r2` |
| Platform | Ubuntu 24.04 · x86-64 · GPU |
| Framework | PyTorch 2.15.0 · torchvision 0.29.2 |
| Toolchain | Python 3.12 · CUDA 13.2.1 · `nvcc` · pip · venv |

Choose a **GPU** plan. Under **Preinstalled environment**, select **PyTorch** and check the version shown above. Once the instance is running, open the web terminal or connect over SSH.

## Run a matrix multiplication on the GPU

Check the installed libraries and run a tiny calculation on the first visible GPU. This example runs offline. Bring your own data and model weights for your project.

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

## Troubleshooting

**`torch.cuda.is_available()` returns `False`**

Run `nvidia-smi` to check GPU visibility. If the GPU appears there, try the example again in a fresh terminal using the preinstalled Python environment.

**A new virtual environment cannot import `torch`**

A standard virtual environment isolates system packages. To reuse this image’s libraries in a new environment, run `python -m venv --system-site-packages .venv` followed by `source .venv/bin/activate`.

**CUDA runs out of memory**

Start with a smaller batch or input resolution. Check the memory available on each card when choosing a plan.

> Save your work in `/home/work` and back it up outside the instance before destroying it. Closing the terminal leaves the instance running and billable.
