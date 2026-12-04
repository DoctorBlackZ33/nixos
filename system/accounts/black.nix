{ pkgs, ... }:
{
  programs.fish.enable = true; # fish activation needs to get out of here, thats ugly
  users.mutableUsers = false;
  users.users.black = {
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "input"
    ];
    #needs changing when running on metal and secret management is up
    hashedPassword = "$6$nixosdev$QyqUycwLZRiiEsmZ4jzHtrAwIZ8EdPikwJnmrFAygYLP9/LO2wGcFGF4UrykL8niiDRN76b8ayhPtTAG/Pj7x1";
  };
}

