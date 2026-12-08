{ config, inputs, ... }:
let
  modules = config.flake.modules.homeManager;
in {
  flake.modules.homeManager = {
    homeMod-direnv = ./direnv.nix;
    homeMod-firefox = ./firefox.nix;
    homeMod-fish = ./fish.nix;
    homeMod-gh = ./gh.nix;
    homeMod-git = ./git.nix;
    homeMod-home-manager = ./home-manager.nix;
    homeMod-hyprland = ./hyprland.nix;
    homeMod-kitty = ./kitty.nix;
    homeMod-lazygit = ./lazygit.nix;
    homeMod-nh = ./nh.nix;
    homeMod-nvf = {
      imports = [ inputs.nvf.homeModules.default ./nvf.nix ];
    };
    homeMod-shell-aliases = ./shell-aliases.nix;
    homeMod-tmux = ./tmux.nix;
    homeMod-yazi = ./yazi.nix;
    homeMod-zoxide = ./zoxide.nix;

    module-set = {
      imports = [
        modules.homeMod-direnv
        modules.homeMod-firefox
        modules.homeMod-fish
        modules.homeMod-gh
        modules.homeMod-git
        modules.homeMod-home-manager
        modules.homeMod-hyprland
        modules.homeMod-kitty
        modules.homeMod-lazygit
        modules.homeMod-nh
        modules.homeMod-nvf
        modules.homeMod-shell-aliases
        modules.homeMod-tmux
        modules.homeMod-yazi
        modules.homeMod-zoxide
      ];
    };
  };
}
