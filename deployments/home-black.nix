{ config, inputs, withSystem, ... }:
let
  modules = config.flake.modules.homeManager;
in {
  flake.homeConfigurations = {
    # Deploy with user@profile for different circumstances like desktops, servers, laptops ect
    "black@desktop" = withSystem "x86_64-linux" ({ pkgs, ... }:
      inputs.home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        modules = [
          modules.home-black
          modules.preferences-black
        ];
      });
  };
}
