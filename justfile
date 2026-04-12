# https://just.systems

default:
    @just --list

# Pull the latest dev-env and Ollama images.
pull-images:
    pwsh -NoLogo -NoProfile -NonInteractive -Command "docker pull ghcr.io/ldj-share/dotfiles/dev-env:latest; docker pull ollama/ollama:latest"

# Delete the dev-cache volume (clears cached build artifacts).
delete-dev-cache:
    docker compose -f .devcontainer/docker-compose.yml -p use-dev-env-example_devcontainer down
    docker volume rm use-dev-env-example_devcontainer_dev-cache