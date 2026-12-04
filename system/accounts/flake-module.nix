{ ... }:
{
  flake.modules.nixos = {
    sysAcc-black = ./black.nix;
  };
}
