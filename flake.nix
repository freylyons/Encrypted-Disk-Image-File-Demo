{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }: 
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; overlays = []; };
    in {
    devShells.${system} = {
      just = with pkgs; mkShell {
        buildInputs = [
          just
        ];
        shellHook = ''
          echo "installed just into environment, you may now run just commands";
        '';
      };

      default = self.devShells.${system}.just; 
    };
  };
}
