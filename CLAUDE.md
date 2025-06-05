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

# Use Scala CLI within the development environment
nix develop -c scala-cli version
nix develop -c scala-cli run .
```

## Architecture

The repository follows a minimal Nix flake structure:

- `flake.nix`: Defines the project's inputs (nixpkgs) and outputs (packages and development shells)
- `flake.lock`: Locks dependency versions for reproducible builds
- Uses nixpkgs-23.11 as the base system
- Targets x86_64-linux architecture by default

The flake exports:
- `packages.default`: The hello package
- `devShells.default`: Development shell with hello and scala-cli available

## Scala Development

This environment includes Scala CLI for modern Scala development:

- **Scala CLI Version**: 1.0.5 (installed via Nix)
- **Default Scala Version**: 3.3.1
- **VS Code Integration**: Metals extension configured in devcontainer

### Scala CLI Usage

```bash
# Check version
scala-cli version

# Run the ZIO Hello World example
nix develop -c scala-cli run hello-zio

# Create and run a simple Scala program
echo 'println("Hello from Scala!")' > hello.scala
scala-cli run hello.scala

# Interactive REPL
scala-cli repl

# Compile to executable
scala-cli package hello.scala -o hello
```

### ZIO Example

The repository includes a ZIO Hello World application at `hello-zio/`:

- **Location**: `hello-zio/src/Main.scala`
- **ZIO Version**: 2.0.21
- **Features**: Demonstrates ZIO effect system with `ZIOAppDefault` and `Console.printLine`

```bash
# Run the ZIO example
nix develop -c scala-cli run hello-zio
```

## Nix Flake Details

- **Inputs**: Uses NixOS/nixpkgs from the nixos-23.11 branch
- **System**: Configured for x86_64-linux
- **Default Package**: `pkgs.hello` (GNU Hello program)
- **Development Shell**: Includes hello in buildInputs for testing