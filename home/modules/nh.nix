{ config, lib, ... }:
let
  cfg = config.homeMod.nh;
in {
  options.homeMod.nh = {
    enable = lib.mkEnableOption "the nh nix helper CLI";

    # exported as NH_HOME_FLAKE so `nh home switch -c black@desktop` needs no -f
    homeFlake = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = "${config.home.homeDirectory}/nixos";
      description = "Default flake for nh home commands, handed over as NH_HOME_FLAKE.";
    };

    clean = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Enable the nh clean user timer";
      };

      dates = lib.mkOption {
        type = lib.types.singleLineStr;
        default = "weekly";
        description = "How often nh clean runs, systemd.time(7) format";
      };

      # complements the system wide nix.gc in system/modules/nix-settings.nix,
      # this one also deletes old home-manager generations before collecting
      extraArgs = lib.mkOption {
        type = lib.types.singleLineStr;
        default = "--keep 5 --keep-since 7d";
        description = "Options given to nh clean when the timer runs";
      };
    };
  };

  config = lib.mkIf cfg.enable {
    programs.nh = {
      enable = true;
      inherit (cfg) homeFlake;

      clean = lib.mkIf cfg.clean.enable {
        enable = true;
        inherit (cfg.clean) dates extraArgs;
      };
    };
  };
}
