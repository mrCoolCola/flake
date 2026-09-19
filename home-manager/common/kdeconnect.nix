{pkgs, config, ...}:{
  home.packages = [ pkgs.kdePackages.qqc2-desktop-style ];
  services.kdeconnect.enable = true;
}