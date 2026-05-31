{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    anchor-overlay.url = "github:vaporif/anchor-overlay";
  };

  outputs = { nixpkgs, anchor-overlay, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        overlays = [ anchor-overlay.overlays.default ];
      };
    in {
      devShells.${system} = {
        default = pkgs.mkShell {
          packages = [
            pkgs.anchor-cli
            pkgs.agave-cli
          ];
        };
      };
    };
}
