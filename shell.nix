{ pkgs ? import <nixpkgs> { } }: pkgs.mkShell {
  buildInputs = with pkgs; [ aws-lc ];
  nativeBuildInputs = [ pkgs.pkg-config ];
}
