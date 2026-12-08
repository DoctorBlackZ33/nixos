{ config, ... }:
let
  # if i intend to do hjem and homemanager hybrid this would need a hjem line too?
  modules = config.flake.modules.homeManager;
  homeTarget = {
    username = "black";
    homeDirectory = "/home/black";
    stateVersion = "26.05";
  };
in {
  # for hjem and homemanager hybrid this would also need a hjem line
  flake.modules.homeManager = {
    home-black = {
      imports = [
        modules.module-set
      ];
      home.username = homeTarget.username;
      home.homeDirectory = homeTarget.homeDirectory;
      home.stateVersion = homeTarget.stateVersion;
    };

    preferences-black = {
      imports = [
        modules.homeProf-base
        modules.homeProf-cli
        modules.homeProf-desktop
      ];

      programs.git.settings = {
        user.name = "DoctorBlack Z 33";
        user.email = "72605982+DoctorBlackZ33@users.noreply.github.com";
      };
    };
  };
}
