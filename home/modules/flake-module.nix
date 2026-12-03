{ config, ... }:
let
  modules = config.flake.modules.homeManager;
in {
  flake.modules.homeManager = {
    homeMod-firefox = ./firefox.nix;
    homeMod-fish = ./fish.nix;
    homeMod-gh = ./gh.nix;
    homeMod-git = ./git.nix;
    homeMod-home-manager = ./home-manager.nix;
    homeMod-hyprland = ./hyprland.nix;
    homeMod-lazygit = ./lazygit.nix;
    homeMod-nvf = ./nvf.nix;
    homeMod-shell-aliases = ./shell-aliases.nix;
    homeMod-yazi = ./yazi.nix;
    homeMod-zoxide = ./zoxide.nix;

    module-set = {
      imports = [
        modules.firefox
        modules.fish
        modules.gh
        modules.git
        modules.home-manager
        modules.hyprland
        modules.lazygit
        modules.nvf
        modules.shell-aliases
        modules.yazi
        modules.zoxide
      ];
    };
  };
}
