{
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
      in {
        devShell = pkgs.mkShell {
          name = "openduelyst-devshell";
          buildInputs = (with pkgs; [
            nodejs
            yarn
            git
            curl
            jq
          ]);

          shellHook = ''
            echo "Welcome to the OpenDuelyst LAN dev environment!"
            echo "Node version: $(node -v)"
            echo "Yarn version: $(yarn -v)"
          '';
        };
      }
    );
}
