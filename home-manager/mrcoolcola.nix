# This is your home-manager configuration file
# Use this to configure your home environment (it replaces ~/.config/nixpkgs/home.nix)
{ inputs, lib, config, pkgs, ... }: 
let
  username = "mrcoolcola";
  homedir = "/home/${username}";
  flake_path = "/home/${username}/nix_flake/";
  variables = {
    PATH = "$HOME/Scripts:$PATH";
    FZF_DEFAULT_OPTS = "--color=spinner:#81A1C1,hl:#616E88,fg:#D8DEE9,header:#616E88,info:#81A1C1,pointer:#81A1C1,marker:#81A1C1,fg+:#D8DEE9,prompt:#81A1C1,hl+:#81A1C1";
  };
in
{
  # You can import other home-manager modules here
  imports = [
    ./common
    ./mrcoolcola/xfce.nix
  ];

  # TODO: Set your username
  home = {
    username = "mrcoolcola";
    homeDirectory = lib.mkDefault "/home/mrcoolcola";
  };
  home.enableNixpkgsReleaseCheck = false;
  home.packages = [ 
    pkgs.unzip
    pkgs.lsof
  ];

  # gtk = {
  #   enable = true;
  #     iconTheme = {
  #     name = "elementary-Xfce-dark";
  #     package = pkgs.elementary-xfce-icon-theme;
  #   };
  #   theme = {
  #     name = "kanagawa";
  #     package = pkgs.kanagawa-gtk-theme;
  #   };
  #   gtk3.extraConfig = {
  #     Settings = ''
  #       gtk-application-prefer-dark-theme=1
  #     '';
  #   };
  #   gtk4.extraConfig = {
  #     Settings = ''
  #       gtk-application-prefer-dark-theme=1
  #     '';
  #   };
  # };
  
  programs = {
    home-manager.enable = true;
    git = {
      enable = true;
      settings.user = {
        name  = "Supply12";
        email = "arseniyshtaub@gmail.com";
      };
    };
  };
  home.file = {
    ".local/share/PrismLauncher/accounts.json".text = ''
      {
          "accounts": [
              {
                  "entitlement": {
                      "canPlayMinecraft": true,
                      "ownsMinecraft": true
                  },
                  "msa-client-id": "",
                  "type": "MSA"
              },
              {
                  "active": true,
                  "profile": {
                      "capes": [
                      ],
                      "id": "3483d03d8f883f1480e9dbeb44f1702d",
                      "name": "mrCoolCola",
                      "skin": {
                          "id": "",
                          "url": "",
                          "variant": ""
                      }
                  },
                  "type": "Offline",
                  "ygg": {
                      "extra": {
                          "clientToken": "a8ec59999e3945f39aa0e906d756e794",
                          "userName": "mrCoolCola"
                      },
                      "iat": 1767344549,
                      "token": "0"
                  }
              }
          ],
          "formatVersion": 3
      }
    '';
    ".local/share/PrismLauncher/accounts.json".force = true;
    ".config/alacritty".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}home-manager/mrcoolcola/alacritty";
    ".config/DeltaChat/accounts/112912d2-840e-4347-9b9c-66bc5a30528e/stickers/".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}home-manager/common/stickers";
    ".config/fastfetch".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/common/fastfetch";
    ".config/halloy".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/common/halloy";
    ".config/syncthingtray.ini".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/mrcoolcola/syncthingtray.ini";
  };

  # Nicely reload system units when changing configs
  systemd.user.startServices = "sd-switch";
  #systemd.user.services.mpris-proxy.enable = true;
  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  home.stateVersion = "25.11";
  dconf = {
    enable = true;
    settings = {
      "org/cinnamon/desktop/applications/terminal" = {
        exec = "alacritty";
        # exec-arg = ""; # argument
      };
    };
  };
}
