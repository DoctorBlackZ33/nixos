{ config, ... }:
let
  modules = config.flake.modules.nixos;
in 
{
  flake.modules.nixos = {
    sysHost-devVM = {
      imports = [
        (import ./vm/shared-imports.nix { inherit modules; })
        ./vm/variables.nix
        ./vm/hardware.nix 
        modules.sysProf-defaults
        modules.sysProf-desktop
      ];
      networking.hostName = "dev-vm-frfr-pilot-test";
    };
  };
}
