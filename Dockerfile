FROM ubuntu:26.04

ARG DEBIAN_FRONTEND=noninteractive

WORKDIR /tools/dotfiles
COPY install.sh .

RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,target=/var/lib/apt/lists,sharing=locked \
    ./install.sh

COPY . .

RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,target=/var/lib/apt/lists,sharing=locked \
    ./setup.sh && TERM=xterm zsh -ic true

ENV VIRTUAL_ENV=/tools/dotfiles/.venv \
    PWNDBG_NO_AUTOUPDATE=1 \
    PATH="/tools/dotfiles/.venv/bin:/root/.cargo/bin:${PATH}"

CMD ["/bin/zsh"]
