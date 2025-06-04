# sandbox

This repository includes a minimal [Nix](https://nixos.org) flake setup.

## Usage

Install the Nix package manager and enable flakes. Then you can enter the development shell or run the default package:

```bash
nix develop   # drop into a shell with `hello` available
nix run       # run the `hello` package
```

## VS Code Dev Containers

If you use [VS Code Dev Containers](https://containers.dev), open this repository in a container. The provided configuration installs Nix automatically so you can run `nix develop` inside the container.
