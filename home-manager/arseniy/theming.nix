{pkgs, ...}:{
  home.packages = [
    pkgs.papirus-icon-theme
    pkgs.kdePackages.breeze-gtk
    ###
    pkgs.libsForQt5.qt5ct
    pkgs.qt6Packages.qt6ct
  ];

  gtk = {
    enable = true;
    gtk2.theme = theme = {
      name = "Breeze-Dark";
      package = pkgs.kdePackages.breeze-gtk;
    };
    gtk3.theme = theme = {
      name = "Breeze-Dark";
      package = pkgs.kdePackages.breeze-gtk;
    };
    gtk4.theme = theme = {
      name = "Breeze-Dark";
      package = pkgs.kdePackages.breeze-gtk;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
  };

  qt = {
    enable = true;
    platformTheme.name = "qtct"; # automatically decides qt version
    qt5ctSettings = {
      Appearance = {
        color_scheme_path = "${pkgs.libsForQt5.qt5ct}/share/qt5ct/colors/darker.conf";
        custom_palette = true; # Required by ^^^
        icon_theme = "Papirus-Dark";
        standard_dialogs = "xdgdesktopportal";
        style = "Fusion";
      };
    };
    qt6ctSettings = {
      Appearance = {
        color_scheme_path = "${pkgs.qt6Packages.qt6ct}/share/qt6ct/colors/darker.conf";
        custom_palette = true; # Required by ^^^
        icon_theme = "Papirus-Dark";
        standard_dialogs = "xdgdesktopportal";
        style = "Fusion";
      };
    };
  };
}
