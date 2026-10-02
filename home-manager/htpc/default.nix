{pkgs, ...}:{
  home.stateVersion = "26.11";
  # home.packages = with pkgs; [ papirus-icon-theme ];
  # plasma manager
  programs.plasma = {
    enable = true;
    # https://thedocumentation.org/plasma-manager/configuration/workspace/
    workspace.wallpaper = "${pkgs.nixos-artwork.wallpapers.nineish-dark-gray}/share/wallpapers/nineish-dark-gray";
    # workspace.iconTheme = "Papirus-Dark"; # it looks ugly in bigscreen
  };
}