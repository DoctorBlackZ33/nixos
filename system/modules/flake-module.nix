{ ... }:
{
  flake.modules.nixos = {
    sysMod-desktop = ./desktop.nix;
    sysMod-development = ./development.nix;
    sysMod-nix-settings = ./nix-settings.nix;
    sysMod-networking = ./networking.nix;
    sysMod-tailscale = ./tailscale.nix;
    sysMod-tty = ./tty.nix;
  };
}
