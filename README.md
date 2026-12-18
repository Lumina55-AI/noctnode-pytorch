# NoctNode PyTorch

PyTorch 2.15.0 and torchvision 0.29.2 on the [NoctNode CUDA image](https://github.com/Lumina55-AI/noctnode-cuda). Use a compatible NVIDIA driver and NVIDIA Container Toolkit for GPU access. The published image targets Linux on x86-64.

## Run

```sh
docker run --rm --gpus all ghcr.io/lumina55-ai/noctnode-pytorch:2.15.0-py312-cuda13.2-ubuntu24.04-r2 python -c 'import torch; print(torch.__version__, torch.cuda.is_available())'
```

## Build locally

```sh
docker build --platform linux/amd64 -t noctnode-pytorch:local .
```

## Publish

Publishing from this repository requires **Write** access for its GitHub Actions workflow on the matching GHCR package. You can build locally without this permission.

Prepend a version to `versions` in [template.json](template.json) with a new tag and its hardware requirements, update the example above and run **Publish image** from the Actions tab on `main`. The workflow checks the version before publishing. Existing versions are kept for reproducible deployments.
