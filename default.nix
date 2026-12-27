{ pkgs ? import <nixpkgs> { }, ... }: pkgs.rustPlatform.buildRustPackage {
  src = pkgs.lib.cleanSource ./.;
  pname = "does-it-build";
  version = "0.1.0";
  cargoLock.lockFile = ./Cargo.lock;
  buildInputs = [ pkgs.sqlite pkgs.aws-lc ];
  nativeBuildInputs = [ pkgs.pkg-config ];
}
