{ config, lib, ... }:
let
  cfg = config.homeMod.yazi;
  fish = config.homeMod.fish;
in
{
  options.homeMod.yazi = {
    enable = lib.mkEnableOption "enable yazi home module";
    
    shellIntegration = lib.mkOption {
      type = lib.types.bool;
      default = true;
      example = "true";
      description = "Enables shell integration";
    };
    
    shellKey = lib.mkOption {
      type = lib.types.str;
      default = "ctrl-x";
      description = "Keybind to open yazi via its wrapper as a tui in the current terminal, see shellIntegration for using it for navigation";
    };

    shellCommand = lib.mkOption { 
      type = lib.types.str;
      default = "y";
      description = "The command that runs Yazi via its binding";
    };
  };

  config = lib.mkIf cfg.enable {
    ## add a check, we want the shell integration for the shell we have not just fish
    programs.yazi = {
      enable = true;
    } // (lib.optionalAttrs fish.enable {
      enableFishIntegration = true;
    });
    # add repaint because for some reason home manager doesn't repaint fish on yazi exit by default
    programs.fish = lib.mkIf fish.enable {
      binds.${cfg.shellKey} = {
        command = cfg.shellCommand;
        repaint = true;
      };
    };
  };
}
