{
  description = "Minimal Nix flake for sandbox";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-23.11";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      packages.${system} = {
        default = pkgs.hello;
        scala-cli = pkgs.scala-cli;
        flix = pkgs.flix;
      };

      devShells.${system} = {
        default = pkgs.mkShell {
          buildInputs = [
            pkgs.hello
          ];
        };

        scala = pkgs.mkShell {
          buildInputs = [
            pkgs.hello
            pkgs.scala-cli
          ];
        };

        flix = pkgs.mkShell {
          buildInputs = [
            pkgs.hello
            pkgs.flix
            pkgs.jdk17
          ];
        };
      };
    };
}
