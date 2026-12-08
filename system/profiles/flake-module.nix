{ ... }:
{
  flake.modules.nixos = {
    sysProf-defaults = ./defaults.nix;
    sysProf-desktop = ./desktop.nix;
  };
}
