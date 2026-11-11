{inputs, ...}:{
  imports = [ inputs.home-manager.nixosModules.home-manager ];
  users.user.backup = {
    isNormalUser = true;
    # for read rights on photos and music
    extraGroups = [ "photoprism" "jellyfin" ];
  };
  home-manager.users.backup = { pkgs, ... }: {
    home.packages = [ pkgs.gnutar ];
    programs.bash.enable = true;
    home.stateVersion = "26.11"; # do not touch
  };
}