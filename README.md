# sandbox

This repository includes a minimal [Nix](https://nixos.org) flake setup.

## Usage

Install the Nix package manager and enable flakes. Then you can enter the development shell or run the default package:

```bash
nix develop   # drop into a shell with `hello` available
nix run       # run the `hello` package
```
