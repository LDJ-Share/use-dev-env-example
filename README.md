# AI Dev Environment — Example Project

An example project configured to use the air-gapped AI dev environment.
Open this folder in VS Code and you get a full AI coding session (Neovim, Pi, OpenCode) backed by a local Ollama sidecar — no cloud APIs, no firewall exceptions.

## Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (Windows/Mac) or Docker CE (Linux)
- [VS Code](https://code.visualstudio.com/) with the [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers) extension

## Quick Start

```bash
git clone https://github.com/LDJ-Share/use-dev-env-example.git
cd use-dev-env-example
```

Pull the images while you still have internet access:

```bash
docker pull ghcr.io/ldj-share/dotfiles/dev-env:latest
docker pull ollama/ollama:0.20.3
```

Open the folder in VS Code and click **Reopen in Container** when prompted.

The container starts, Ollama comes up healthy, and Pi / OpenCode are automatically pointed at `http://ollama:11434`. No further configuration needed.

## Pull a Model

The Ollama sidecar starts empty. Pull at least one model before using the AI tools.

Here are the models pre-configured for Pi and OpenCode

- deepseek-coder-v2:16b 
- deepseek-r1:8b
- gemma4:26b
- gemma4:e4b
- qwen3.5:9b
- qwen3:1.7b
- qwen3:4b

```bash
# From your host, verify/find the name of the ollama service:
docker ps
```
### Recommended models

```bash
docker exec use-dev-env-example-ollama-1 ollama pull qwen3:1.7b
```

Pulled models persist in the `ollama-data` Docker volume across container restarts.

## Overriding Defaults

Copy `.env.example` to `.env` and uncomment the lines you need:

| Override | What it does |
|---|---|
| `DEV_ENV_IMAGE=...:<sha>` | Pin to a specific released image instead of `:latest` |
| `OLLAMA_HOST=http://10.10.10.10:11434` | Use a Windows host Ollama (with GPU) instead of the compose sidecar |

## Air-Gap Deployment

For machines with no internet access, see the [main repository README](https://github.com/LDJ-Share/.dotfiles/blob/master/README.md) for:

- Exporting the full image bundle for offline transport (`image-export.sh`)
- Importing the bundle on the air-gapped machine (`image-import.sh`)
- Optional GPU (CUDA) enablement
- Manual Ollama model import into the shared volume
