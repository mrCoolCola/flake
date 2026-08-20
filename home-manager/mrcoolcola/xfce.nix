{pkgs, ...}:{
  home.packages = [
    pkgs.xfce4-whiskermenu-plugin
    pkgs.xfce4-weather-plugin
    pkgs.xfce4-xkb-plugin
    ###
    pkgs.papirus-icon-theme
    pkgs.vimix-cursors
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
}