# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a minimal sandbox repository featuring a Nix flake setup. The project demonstrates basic Nix flake configuration with the `hello` package as the default application and development environment.

## Development Environment

This project uses Nix for reproducible development environments. All dependencies and build tools are managed through the Nix flake.

### Essential Commands

```bash
# Enter development shell with all dependencies
nix develop

# Run the default package (hello)
nix run

# Build the default package
nix build
```

## Architecture

The repository follows a minimal Nix flake structure:

- `flake.nix`: Defines the project's inputs (nixpkgs) and outputs (packages and development shells)
- `flake.lock`: Locks dependency versions for reproducible builds
- Uses nixpkgs-23.11 as the base system
- Targets x86_64-linux architecture by default

The flake exports:
- `packages.default`: The hello package
- `devShells.default`: Development shell with hello available

## Nix Flake Details

- **Inputs**: Uses NixOS/nixpkgs from the nixos-23.11 branch
- **System**: Configured for x86_64-linux
- **Default Package**: `pkgs.hello` (GNU Hello program)
- **Development Shell**: Includes hello in buildInputs for testing