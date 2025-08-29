{
  #TODO: policy.json podman

  description = "Flake for OpenDuelyst LAN mod project";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = import nixpkgs {inherit system;};
        nodejs = pkgs.nodejs_24;
      in {
        devShell = pkgs.mkShell {
          name = "openduelyst-devshell";
          buildInputs = (with pkgs; [
            nodejs
            yarn-berry_4
            corepack
            git
            curl
            jq
            podman
            podman-compose
            podman-tui
          ]);

          shellHook = ''
            echo "Welcome to the OpenDuelyst LAN dev environment!"
            echo "Node version: $(node -v)"
            echo "Yarn version: $(yarn -v)"
            yarn workspace focus
            yarn tsc:chroma-js
          '';
        };
      }
    );
}
