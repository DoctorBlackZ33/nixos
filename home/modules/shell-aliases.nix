{ config, lib, ... }:
let
  fish = config.homeMod.fish;
in
{
  options.homeMod.shellAliases.enable =
    lib.mkEnableOption "Enable shared shell convenience commands.";

  config = lib.mkIf (config.homeMod.shellAliases.enable && fish.enable) {
    programs.fish.shellAliases = {
      ll = "ls -lah";
      la = "ls -A";
      lg = "lazygit";
    };
  };
}
