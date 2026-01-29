{ inputs, lib, config, pkgs, ... }:
let
  username = "arseniy";
  variables = {
    #HTTP_PROXY="socks5://192.168.0.20:1080";
    #HTTPS_PROXY="socks5://192.168.0.20:1080";
    QT_QPA_PLATFORMTHEME="qt5ct";
    PATH="$HOME/Scripts:$PATH";
    TERM="xterm";
    #STEAM_EXTRA_COMPAT_TOOLS_PATHS="${HOME}/.steam/root/compatibilitytools.d”;
  };
in
{
  home = {
    username = "arseniy";
    homeDirectory = lib.mkDefault "/home/arseniy";
  };
  /* The home.stateVersion option does not have a default and must be set */
  home.stateVersion = "25.11";
  home.enableNixpkgsReleaseCheck = false;
  /* Here goes the rest of your home-manager config, e.g. home.packages = [ pkgs.foo ]; */

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = [ "nemo.desktop" ];
      "application/x-gnome-saved-search" = [ "nemo.desktop" ];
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
    };
    home-manager.enable = true;
    zsh = {
      enable = true;
      sessionVariables = variables;
      shellAliases = {
        nrs = "sudo nixos-rebuild switch --flake $HOME/nixos-config --impure";
      };
    };
    bash.sessionVariables = variables;
  };
  
  home.file = {
    ".config/dunst/dunstrc".source = "/home/${username}/nixos-config/home-manager/arseniy/dunstrc";
    ".config/fastfetch".source = "/home/${username}/nixos-config/home-manager/arseniy/fastfetch";
    ".config/polybar/config.ini".source = "/home/${username}/nixos-config/home-manager/arseniy/polybar-cfg.ini";
    ".config/wireplumber".source = "/home/${username}/nixos-config/home-manager/arseniy/wireplumber";
    ".config/rofi".source = "/home/${username}/nixos-config/home-manager/arseniy/rofi";
    ".ssh".source = "/home/${username}/nixos-config/home-manager/ssh";
    ".config/halloy/config.toml".source = "/home/${username}/nixos-config/home-manager/halloy.toml";

    ".profile".text = ''
      export PATH="$HOME/Scripts:$PATH"
    '';

    ".tmux.conf".text = ''
      set -g pane-active-border-style fg='#1B81E5'
      set -g pane-border-style fg='#0F487F'
      set -g status-bg '#333333'
      set -g status-fg white
      bind-key -T root WheelUpPane if-shell -F -t = "#{mouse_any_flag}" "send-keys -M" "if -Ft= \"#{pane_in_mode}\" \"send-keys -M\" \"copy-mode -et=\""
    '';
    ".config/kitty/kitty.conf".text = ''
      cursor #1e90ff
      cursor_blink_interval 0.45 ease-in-out
      cursor_trail 1
      cursor_trail_decay 0.1 0.4

      scrollback_lines 2000

      url_color #0087bd
      url_style dashed

      background_opacity         0.6
      dynamic_background_opacity yes

      map ctrl+g copy_ansi_to_clipboard
    '';
    ".local/share/applications/vesktop.desktop".text = ''
      [Desktop Entry]
      Categories=Network;InstantMessaging;Chat
      Exec=env http_proxy=socks5://192.168.0.25:1080 https_proxy=socks5://192.168.0.25:1080 vesktop --proxy-server="socks5://192.168.0.25:1080"
      GenericName=Internet Messenge
      Icon=vesktop
      Keywords=discord;vencord;electron;chat
      Name=Vesktop
      StartupWMClass=Vesktop
      Type=Application
      Version=1.4
      MimeType=x-scheme-handler/discord;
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