{ config, lib, ... }:
let
  cfg = config.homeMod.tmux;
in {
  options.homeMod.tmux = {
    enable = lib.mkEnableOption "Enable tmux as the terminal multiplexer";
    
    colorScheme = lib.mkOption {
      type = lib.types.str;
      default = "tmux-256color";
      description = "Set the colorscheme of the tmux shells as a string";
    };
  };

  config = lib.mkIf cfg.enable {
    programs.tmux = {
      enable = cfg.enable;
      terminal = cfg.colorScheme;
    };
  };
}
