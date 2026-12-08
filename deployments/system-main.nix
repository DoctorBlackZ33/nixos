{ config, inputs, ... }:

let
  modules = config.flake.modules.nixos;
in {
  flake.nixosConfigurations = {
    system-main = inputs.nixpkgs.lib.nixosSystem {
      modules = [
        modules.sysHost-devVM
        modules.sysAcc-black
      ];
    };
  };
}

