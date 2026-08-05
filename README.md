# dotfiles

Personal dotfiles and CTF environment.

## Installation

- Clone this repository:
```sh
git clone --recurse-submodules https://github.com/insuyun/dotfiles.git
cd dotfiles
```

- Install dependencies with a root privilege
``` sh
./install.sh
```

- Setup environment

```sh
./setup.sh
```

The installation includes `gdb`/`pwndbg`, `ropr`, `hashcat`, `sqlmap`, `angr`,
and `pwntools`. Python 3.12 or newer is required. The Python tools are installed
in the repository-local virtual environment:

```sh
source .venv/bin/activate
```

## Installation (with docker)

Initialize the submodules before building the Ubuntu 26.04 image:

```sh
git submodule update --init --recursive
docker build -t pwn_docker .
docker run --privileged -v "$(pwd):/mnt" -it pwn_docker
```
