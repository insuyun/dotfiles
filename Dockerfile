FROM ubuntu:26.04

ARG DEBIAN_FRONTEND=noninteractive

WORKDIR /tools/dotfiles
COPY . .

RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,target=/var/lib/apt/lists,sharing=locked \
    ./install.sh && ./setup.sh

CMD ["/bin/zsh"]
