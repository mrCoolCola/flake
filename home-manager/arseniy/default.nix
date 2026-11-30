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
    ../common
    ./picom.nix
    ./nemo.nix
    ./theming.nix
    ./polybar.nix
    ./cdrom_eject.nix
    inputs.sops-nix.homeManagerModules.sops
  ];

  sops = {
    age.keyFile = "/home/${username}/.config/sops/age/keys.txt"; # must have no password!
    defaultSopsFile = ../../.sops.yaml;
    secrets = {
      "yadisk-passwd" = {
        sopsFile = ../../secrets/yadisk-passwd.yaml;
        mode = "0400";
      };
      "irc_passwd" = {
        sopsFile = ../../secrets/irc_passwd.yaml;
        mode = "0400";
      };
    };
  };

  home = {
    username = "${username}";
    homeDirectory = lib.mkDefault "${homeDirectory}";
    /* The home.stateVersion option does not have a default and must be set */
    stateVersion = "26.05";
    enableNixpkgsReleaseCheck = false;
    /* Here goes the rest of your home-manager config, e.g. home.packages = [ pkgs.foo ]; */
    sessionVariables = variables;
    packages = with pkgs; [
      yandex-disk 
      teamspeak6-client
      keepassxc feishin
      # desktop things
      xfce4-taskmanager dex 
      feh rofi polybar pavucontrol
      xfce4-screenshooter picom dunst 
      conky qimgv nemo blueman soteria
      networkmanagerapplet qalculate-qt
      kdePackages.ark kdePackages.kate
    ];
  };

  xdg = {
    configFile = {
      "mimeapps.list".force = true;
      # "yandex-disk/config.cfg".text = ''
      #   auth="${config.sops.secrets.yadisk-passwd.path}"
      #   dir="/home/arseniy/Yandex.Disk"
      #   proxy="no"
      # '';
    };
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
    autostart = {
      enable = true;
      entries = [
        "${pkgs.retroshare}/share/applications/retroshare.desktop"
        # "${pkgs.ayugram-desktop}/share/applications/com.ayugram.desktop.desktop"
        # "${pkgs.qbittorrent}/share/applications/org.qbittorrent.qBittorrent.desktop"
        # "${pkgs.keepassxc}/share/applications/org.keepassxc.KeePassXC.desktop"
        # "${config.home.homeDirectory}/.local/share/applications/vesktop.desktop"
        # "${config.home.homeDirectory}/.local/share/applications/qbittorrent_i2p.desktop"
      ];
    };
  };

  services.systembus-notify.enable = true;

  programs = {
    home-manager.enable = true;
  };
  
  home.file = {
    # fix for rofi
    ".ssh/config".source = config.lib.file.mkOutOfStoreSymlink "/etc/ssh/ssh_config";
    ".config/dunst/dunstrc".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/arseniy/dotfiles/dunstrc";
    # ".config/polybar/config.ini".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/arseniy/dotfiles/polybar-cfg.ini";
    ".config/wireplumber".source = "${flake_path}/home-manager/arseniy/dotfiles/wireplumber";
    ".config/rofi".source = "${flake_path}/home-manager/arseniy/dotfiles/rofi";
    ".config/i3".source = "${flake_path}/home-manager/arseniy/dotfiles/i3";
    # ".local/share/applications/eject.desktop".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}home-manager/arseniy/dotfiles/eject.desktop";
    ".conky/conky.conf".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/arseniy/dotfiles/conky/conky.conf";
    ".conky/remote.conf".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/arseniy/dotfiles/conky/remote.conf";
    ".config/qimgv/qimgv.conf".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/arseniy/dotfiles/qimgv.conf";
    ".config/halloy".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/common/dotfiles/halloy";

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
}
