FROM ghcr.io/lumina55-ai/noctnode-cuda:12.8.2-py312-ubuntu24.04-r1

RUN pip install --break-system-packages --no-cache-dir --root-user-action=ignore \
      --index-url https://download.pytorch.org/whl/cu128 \
      torch==2.11.0+cu128 torchvision==0.26.0+cu128 \
 && test -f /usr/lib/python3.12/EXTERNALLY-MANAGED \
 && python -c 'import torch; \
assert torch.version.cuda == "12.8", torch.version.cuda; \
print("arch_flags:", torch._C._cuda_getArchFlags())'

LABEL org.opencontainers.image.source="https://github.com/Lumina55-AI/noctnode-pytorch"
