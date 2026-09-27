{pkgs, ...}:{
  home.packages = [ pkgs.kdePackages.qqc2-desktop-style ];
  services.kdeconnect = {
    enable = true;
    package = pkgs.kdePackages.kdeconnect-kde;
  };
}