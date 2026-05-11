FROM nvidia/cuda:13.0.1-runtime-ubuntu24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    python3-dev \
    python3-venv \
    python3-pip \
    git-lfs \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -u 9000 vllm

WORKDIR /app

RUN python3 -m venv /opt/vllm_env \
    && /opt/vllm_env/bin/pip install --no-cache-dir vllm \
    && chown -R vllm:vllm /opt/vllm_env

ENV PATH="/opt/vllm_env/bin:$PATH"

# Create directories for model and config
RUN mkdir -p /models /config \
    && chown -R vllm:vllm /models /config

# Copy the vLLM config file
COPY --chown=vllm:vllm config.yaml /config/config.yaml

ENV HF_HOME=/workspace/vllm/.cache/huggingface

RUN mkdir -p /workspace/vllm/.cache/huggingface \
    && chown -R vllm:vllm /workspace/vllm

USER vllm

EXPOSE 8000

# HF_TOKEN must be provided at runtime
ENV HF_TOKEN=""

# Use the config file instead of CLI arguments
ENTRYPOINT ["vllm", "serve", "--config", "/config/config.yaml"]