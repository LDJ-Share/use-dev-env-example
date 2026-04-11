FROM ${DEV_ENV_IMAGE:-ghcr.io/ldj-share/dotfiles/dev-env:latest}
ARG TZ
ENV TZ="$TZ"

ARG USERNAME=dev

USER root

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
