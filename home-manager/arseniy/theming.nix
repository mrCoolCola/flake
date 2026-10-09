{pkgs, ...}:{
  home.packages = [
    pkgs.papirus-icon-theme
    pkgs.kdePackages.breeze-gtk
    ###
    pkgs.libsForQt5.qt5ct
    pkgs.qt6Packages.qt6ct
  ];

  home.pointerCursor = let getFrom = url: hash: name: {
      gtk.enable = true;
      x11.enable = true;
      enable = true;
      name = name;
      size = 48;
      package = pkgs.runCommand "moveUp" { } ''
        mkdir -p $out/share/icons
        ln -s ${
          pkgs.fetchzip {
            url = url;
            hash = hash;
          }
        } $out/share/icons/${name}
      '';
    };
  in getFrom "https://github.com/supermariofps/hatsune-miku-windows-linux-cursors/releases/download/1.2.6/miku-cursor-linux.tar.xz"
    "sha256-qxWhzTDzjMxK7NWzpMV9EMuF5rg9gnO8AZlc1J8CRjY="
    "miku-cursor-linux";

  gtk = {
    enable = true;
    gtk2.theme = {
      name = "Breeze-Dark";
      package = pkgs.kdePackages.breeze-gtk;
    };
    gtk3.theme = {
      name = "Breeze-Dark";
      package = pkgs.kdePackages.breeze-gtk;
    };
    gtk4.theme = {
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
