{ ... }:
{
  flake.modules.homeManager = {
    homeProf-base = ./base.nix;
    homeProf-cli = ./cli.nix;
    homeProf-desktop = ./desktop.nix;
  };
}
