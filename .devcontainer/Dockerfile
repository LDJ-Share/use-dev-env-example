FROM ${DEV_ENV_IMAGE:-ghcr.io/ldj-share/dotfiles/dev-env:latest}
ARG TZ
ENV TZ="$TZ"

ARG USERNAME=dev

USER root

# Install basic development tools and iptables/ipset
RUN apt-get update && apt-get install -y --no-install-recommends \
  less \
  git \
  procps \
  sudo \
  fzf \
  zsh \
  man-db \
  unzip \
  gnupg2 \
  gh \
  iptables \
  ipset \
  iproute2 \
  dnsutils \
  aggregate \
  jq \
  nano \
  vim \
  htop \
  && apt-get clean && rm -rf /var/lib/apt/lists/*

# ARG USER_UID=1001
# ARG USER_GID=1001

# # Remap dev user UID/GID to match host user, then fix /home/dev ownership.
# # Done before any tool installs so the chown is fast (nearly empty home dir).
# RUN groupmod -g $USER_GID dev && \
#   usermod -u $USER_UID dev && \
#   chown -R dev:dev /home/dev

# Persist bash history
RUN SNIPPET="export PROMPT_COMMAND='history -a' && export HISTFILE=/commandhistory/.bash_history" \
  && mkdir /commandhistory \
  && touch /commandhistory/.bash_history \
  && chown -R $USERNAME /commandhistory

# Set `DEVCONTAINER` environment variable to help with orientation
ENV DEVCONTAINER=true

# Create workspace and set permissions.
RUN mkdir -p /workspace && \
  chown -R dev:dev /workspace

WORKDIR /workspace

USER dev

RUN dotnet tool install -g JetBrains.ReSharper.GlobalTools
RUN export PATH="$PATH:/home/dev/.dotnet/tools"

ENV SHELL=/bin/zsh
ENV EDITOR=nvim
ENV VISUAL=nvim

USER root

# Copy and set up firewall script
COPY .devcontainer/init-firewall.sh /usr/local/bin/init-firewall.sh
RUN chmod +x /usr/local/bin/init-firewall.sh && \
  echo "dev ALL=(root) NOPASSWD: /usr/local/bin/init-firewall.sh" > /etc/sudoers.d/dev-firewall && \
  chmod 0440 /etc/sudoers.d/dev-firewall
USER dev
