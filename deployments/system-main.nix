{ config, inputs, ... }:

let
  modules = config.flake.modules.nixos;
in {
  flake.nixosConfigurations = {
    desktop = inputs.nixpkgs.lib.nixosSystem {
      modules = [
        modules.host-desktop
        modules.account-black
        modules.system-tailscale
      ];
    };
  };
}

