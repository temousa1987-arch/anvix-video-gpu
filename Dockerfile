# ANVIX Video Studio GPU image: ComfyUI + LongCat-Avatar + Wan Animate deps + SageAttention preinstalled.
# Models are NOT baked in (25-55 GB); gpu_bootstrap.sh downloads them (~30 s) or reads the network volume.
# Base pinned to the image every pod already caches -> only our ~3 GB layer is pulled.
FROM runpod/pytorch:1.0.2-cu1281-torch280-ubuntu2404
LABEL org.opencontainers.image.source=https://github.com/temousa1987-arch/anvix-video-gpu
ARG COMFY_REF=master
ENV PIP_NO_CACHE_DIR=1 HF_XET_HIGH_PERFORMANCE=1
RUN git clone -q --depth 1 -b ${COMFY_REF} https://github.com/comfyanonymous/ComfyUI /root/ComfyUI \
 && git clone -q --depth 1 https://github.com/Pixelailabs/ComfyUI-LongCat-Avatar-PixelAILabs /root/ComfyUI/custom_nodes/ComfyUI-LongCat-Avatar-PixelAILabs \
 && python3 -m venv --system-site-packages /opt/venv \
 && /opt/venv/bin/pip install -q -U pip huggingface_hub hf_xet yt-dlp \
 && /opt/venv/bin/pip install -q -r /root/ComfyUI/requirements.txt \
 && /opt/venv/bin/pip install -q -r /root/ComfyUI/custom_nodes/ComfyUI-LongCat-Avatar-PixelAILabs/requirements.txt \
 && /opt/venv/bin/pip install -q sageattention==1.0.6 \
 && /opt/venv/bin/python -c "import sageattention, yt_dlp" \
 && touch /root/.pip_ok /root/.image_ok
# keep the base image's entrypoint (/start.sh: sshd + PUBLIC_KEY)
