{ config, lib, ... }:
let
  cfg = config.homeMod.kitty;
in 
{
  options.homeMod.kitty.enable = lib.mkOption {
    type = lib.types.bool;
    default = false;
    description = "Enable Kitty terminal emulator.";
  };

  config = lib.mkIf cfg.enable {
    programs.kitty.enable = true;
  };
}
