{pkgs, ...}:{
  home.stateVersion = "26.11";
  # plasma manager
  programs.plasma = {
    enable = true;
    workspace.wallpaper = "${pkgs.nixos-artwork.wallpapers.nineish-dark-gray}/share/wallpapers/nineish-dark-gray";
  };
}