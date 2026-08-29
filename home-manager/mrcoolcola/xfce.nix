{pkgs, ...}:{
  home.packages = [
    pkgs.xfce4-whiskermenu-plugin
    pkgs.xfce4-weather-plugin
    pkgs.xfce4-xkb-plugin
    ###
    pkgs.papirus-icon-theme
    pkgs.vimix-cursors
    ###
    pkgs.libsForQt5.qt5ct
    pkgs.qt6Packages.qt6ct
  ];
  xfconf = {
    enable = true;
    settings = {
      xfce4-panel = {
        "plugins/plugin-20/button-icon" = "distributor-logo-nixos";
      };
      xsettings = {
        "Net/IconThemeName" = "Papirus-Dark";
        "Net/ThemeName" = "Nashville96-Kanagawa";
        "Gtk/CursorThemeName" = "Vimix-cursors";
      };
      xfwm."theme" = "Nashville96-Kanagawa";
    };
  };
  gtk = {
    enable = true;
    gtk3.extraConfig = {
      Settings = ''
        gtk-application-prefer-dark-theme=1
        gtk-theme-name=Nashville96-Kanagawa
        gtk-icon-theme-name=Papirus-Dark
      '';
    };
    gtk4.extraConfig = {
      Settings = ''
        gtk-application-prefer-dark-theme=1
        gtk-theme-name=Nashville96-Kanagawa
        gtk-icon-theme-name=Papirus-Dark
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
        color_scheme_path = "${pkgs.qt6Packages.qt6ct}/share/qt6ct/colors/darker.conf";
        custom_palette = true; # Required by ^^^
        icon_theme = "Papirus-Dark";
        standard_dialogs = "xdgdesktopportal";
        style = "Fusion";
      };
    };
  };
}
