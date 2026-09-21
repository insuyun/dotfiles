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
and `pwntools`. The CTF packages use Python 3.12 or 3.13 and are installed in the
repository-local virtual environment. On systems that only provide Python 3.14,
the setup downloads a compatible Python 3.13 runtime with `uv`:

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

The container adds the CTF virtual environment and Cargo binaries to `PATH`
automatically.
