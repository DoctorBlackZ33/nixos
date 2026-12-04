{ ... }:
{
  flake.modules.nixos = {
    sysProf-defaults = ./defaults.nix;
  };
}
