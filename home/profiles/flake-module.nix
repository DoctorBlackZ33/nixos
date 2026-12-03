{ ... }:
{
  flake.modules.homeManager = {
    profile-base = ./base.nix;
    profile-cli = ./cli.nix;
    profile-desktop = ./desktop.nix;
  };
}
