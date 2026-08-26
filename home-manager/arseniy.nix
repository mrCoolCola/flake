{ inputs, lib, config, pkgs, ... }:
let
  username = "arseniy";
  homeDirectory = "/home/arseniy";
  flake_path = "/home/${username}/nix_flake";
  variables = {
    PATH = "$HOME/Scripts:$PATH";
    FZF_DEFAULT_OPTS = "--color=spinner:#81A1C1,hl:#616E88,fg:#D8DEE9,header:#616E88,info:#81A1C1,pointer:#81A1C1,marker:#81A1C1,fg+:#D8DEE9,prompt:#81A1C1,hl+:#81A1C1";
  };
in
{
  imports = [
    ./common
    ./arseniy/picom.nix
  ];

  home = {
    username = "${username}";
    homeDirectory = lib.mkDefault "${homeDirectory}";
  };
  /* The home.stateVersion option does not have a default and must be set */
  home.stateVersion = "25.11";
  home.enableNixpkgsReleaseCheck = false;
  /* Here goes the rest of your home-manager config, e.g. home.packages = [ pkgs.foo ]; */

  xdg = {
    configFile."mimeapps.list".force = true;
    mimeApps = {
      enable = true;
      defaultApplications = {
        "inode/directory" = [ "nemo.desktop" ];
        "application/x-gnome-saved-search" = [ "nemo.desktop" ];
        "x-scheme-handler/tg" = [ "com.ayugram.desktop.desktop" ];
        "application/x-xdg-protocol-tg" = [ "com.ayugram.desktop.desktop" ]; 
        "text/html" = [ "firefox.desktop" ];
        "application/xhtml+xml" = [ "firefox.desktop" ];
        "application/x-www-form-urlencoded" = [ "firefox.desktop" ];
        "text/xml" = [ "firefox.desktop" ];
        "application/xml" = [ "firefox.desktop" ];
        "x-scheme-handler/http" = [ "firefox.desktop" ];
        "x-scheme-handler/https" = [ "firefox.desktop" ];
        "x-scheme-handler/about" = [ "firefox.desktop" ];
      };
    };
  };

  home.sessionVariables = variables;
  programs = {
    git = {
      enable = true;
      settings.user = {
        name  = "Supply12";
        email = "arseniyshtaub@gmail.com";
      };
      settings.init.defaultBranch = "main";
    };
    home-manager.enable = true;
  };
  
  home.file = {
    # fix for rofi
    ".ssh/config".source = config.lib.file.mkOutOfStoreSymlink "/etc/ssh/ssh_config";
    ".config/dunst/dunstrc".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/arseniy/dunstrc";
    ".config/polybar/config.ini".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/arseniy/polybar-cfg.ini";
    ".config/wireplumber".source = "${flake_path}/home-manager/arseniy/wireplumber";
    ".config/rofi".source = "${flake_path}/home-manager/arseniy/rofi";
    ".config/i3/config".source = "${flake_path}/home-manager/arseniy/i3";
    ".local/share/applications/eject.desktop".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}home-manager/arseniy/eject.desktop";
    # ".config/DeltaChat/accounts/112912d2-840e-4347-9b9c-66bc5a30528e/stickers/".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/common/stickers";
    ".conky/conky.conf".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/arseniy/conky.conf";
    ".config/fastfetch".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/common/fastfetch";
    ".config/halloy".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/common/halloy";
    
    ".profile".text = ''
      export PATH="$HOME/Scripts:$PATH"
    '';
    ".tmux.conf".text = ''
      set -g pane-active-border-style fg='#1B81E5'
      set -g pane-border-style fg='#0F487F'
      set -g status-bg '#333333'
      set -g status-fg white
      set -g allow-passthrough on
      set -ga update-environment TERM
      set -ga update-environment TERM_PROGRAM
      #bind-key -T root WheelUpPane if-shell -F -t = "#{mouse_any_flag}" "send-keys -M" "if -Ft= \"#{pane_in_mode}\" \"send-keys -M\" \"copy-mode -et=\""
    '';
    ".config/kitty/kitty.conf".text = ''
      cursor #1e90ff
      cursor_blink_interval 0.45 ease-in-out
      cursor_trail 1
      cursor_trail_decay 0.1 0.4

      scrollback_lines 2000

      url_color #0087bd
      url_style dashed

      background_blur 1
      background_opacity         0.6
      dynamic_background_opacity yes

      map ctrl+g copy_ansi_to_clipboard
    '';
  };

  dconf = {
    enable = true;
    settings = {
      "org/cinnamon/desktop/applications/terminal" = {
        exec = "kitty";
        # exec-arg = ""; # argument
      };
    };
  };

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
