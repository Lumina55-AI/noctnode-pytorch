<p align="center">
  <img src="./icon.svg" alt="PyTorch" width="64" height="64">
</p>

<h1 align="center">NoctNode PyTorch</h1>

<p align="center">Train models and run vision or tensor workloads on NVIDIA GPUs with PyTorch, torchvision, and the full CUDA Toolkit.</p>

| Version | Framework | CUDA Toolkit (`nvcc`) | Min Driver |
| --- | --- | --- | --- |
| `2.15.0-py312-cuda13.2-ubuntu24.04-r3` | PyTorch 2.15.0 · torchvision 0.29.2 | Full CUDA Toolkit 13.2.1 (`nvcc`) | R595+ (recommended) |
| `2.11.0-py312-cuda12.8-ubuntu24.04-r1` | PyTorch 2.11.0 · torchvision 0.26.0 | Full CUDA Toolkit 12.8.2 (`nvcc`) | R570+ |

Both versions run on Ubuntu 24.04 (x86-64) with Python 3.12, the **full CUDA Toolkit and `nvcc`** (`/usr/local/cuda/bin`), GCC/G++, Git, `curl`, `wget`, Vim, nano, `tmux`, `jq`, `htop`, `nvtop`, and network/DNS utilities. Bring your own datasets and model weights. PyTorch Hub caches reuse `~/.cache/torch` under `/home/work`.

Choose a **GPU** plan. Under **Preinstalled environment**, select **PyTorch** and pick the version you need from the table above. Once the instance is running, open the web terminal or connect over SSH.

## Run a matrix multiplication on the GPU

Check the installed libraries and run a small calculation on the first visible GPU. This example runs offline.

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

The final line should read `cuda:0 13.0`, confirming execution on the GPU. On multi-GPU instances, compare `GPU count` with the card count you selected.

## Troubleshooting

**`torch.cuda.is_available()` returns `False`?** Run `nvidia-smi` to verify GPU visibility. If the GPU is visible, run the script again in a fresh terminal using the preinstalled Python.

**Installing extra packages or building extensions?** System Python keeps `externally-managed-environment` protection. Create a project virtual environment that reuses preinstalled PyTorch: `python -m venv --system-site-packages .venv && source .venv/bin/activate`, then install with `python -m pip install`. When compiling CUDA extensions, export `PATH="/usr/local/cuda/bin:$PATH"` if `nvcc` is not in your shell path.

**CUDA runs out of memory?** Lower the batch size or input resolution and verify per-GPU memory for your selected plan.

> Save your work in `/home/work` and back it up outside the instance before destroying it. Closing the terminal leaves the instance running and billable.
