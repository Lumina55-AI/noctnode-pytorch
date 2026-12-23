FROM ghcr.io/lumina55-ai/noctnode-cuda:13.2.1-py312-ubuntu24.04-r4

RUN pip install --break-system-packages --no-cache-dir --root-user-action=ignore \
      torch==2.15.0 torchvision==0.29.2 \
 && test -f /usr/lib/python3.12/EXTERNALLY-MANAGED \
 && python -c 'import torch; \
assert torch.version.cuda == "13.2", torch.version.cuda; \
missing = {"sm_80", "sm_90", "sm_100", "sm_120"} - set(torch._C._cuda_getArchFlags().split()); \
assert not missing, missing'

LABEL org.opencontainers.image.source="https://github.com/Lumina55-AI/noctnode-pytorch"
