# vLLM Dockerised Serving with Config File

Serve any vLLM-compatible model using a YAML configuration file.

## Prerequisites

- **NVIDIA GPU** with CUDA support
- **NVIDIA Container Toolkit** ([install guide](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html))
- **Docker** and **Docker Compose**
- Model files placed in `./models/mymodel/` (or adjust `model` path in `config.yaml`)

## Project Structure
.
├── Dockerfile
├── config.yaml # vLLM native config
├── docker-compose.yaml
├── README.md
└── models/ # Place your model here
└── mymodel/
├── config.json
├── tokenizer.json
└── *.safetensors


## Quick Start

### Option 1: Local Model (offline)

1. **Place your model** in `./models/mymodel/`

2. **Start the service**:
   ```bash
   docker compose up -d