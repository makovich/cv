{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/f4244ef33645badc8157562b5e80748929b396c2.tar.gz") {} }:

pkgs.mkShellNoCC {
  name = "mkcv";
  packages = with pkgs; [
    typst
    neovim
  ];
}

