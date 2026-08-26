{pkgs, ...}:{
  home.packages = [
    pkgs.papirus-icon-theme
    ###
    pkgs.libsForQt5.qt5ct
    pkgs.qt6Packages.qt6ct
  ];

  gtk = {
    enable = true;
    gtk3.extraConfig = {
      Settings = ''
        gtk-application-prefer-dark-theme=1
      '';
    };
    gtk4.extraConfig = {
      Settings = ''
        gtk-application-prefer-dark-theme=1
      '';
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
        color_scheme_path = "${pkgs.qt6Packages.qt6ct}/share/qt5ct/colors/darker.conf";
        custom_palette = true; # Required by ^^^
        icon_theme = "Papirus-Dark";
        standard_dialogs = "xdgdesktopportal";
        style = "Fusion";
      };
    };
  };
}
