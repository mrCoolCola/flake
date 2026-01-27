# This is your home-manager configuration file
# Use this to configure your home environment (it replaces ~/.config/nixpkgs/home.nix)
{ inputs, lib, config, pkgs, ... }: 
let
  username = "mrcoolcola";
  homedir = "/home/$username";
in
{
  # You can import other home-manager modules here
  imports = [
    # If you want to use home-manager modules from other flakes (such as nix-colors):
    # inputs.nix-colors.homeManagerModule

    # You can also split up your configuration and import pieces of it here:
    # ./nvim.nix
  ];

  nixpkgs = {
    # You can add overlays here
    overlays = [
      # If you want to use overlays exported from other flakes:
      # neovim-nightly-overlay.overlays.default

      # Or define it inline, for example:
      # (final: prev: {
      #   hi = final.hello.overrideAttrs (oldAttrs: {
      #     patches = [ ./change-hello-to-hi.patch ];
      #   });
      # })
    ];
    # Configure your nixpkgs instance
    config = {
      # Disable if you don't want unfree packages
      allowUnfree = true;
      # Workaround for https://github.com/nix-community/home-manager/issues/2942
      allowUnfreePredicate = _: true;
    };
  };

  # TODO: Set your username
  home = {
    username = "mrcoolcola";
    #homeDirectory = "/home/mrcoolcola/";
  };

  # Add stuff for your user as you see fit:
  # programs.neovim.enable = true;
  # home.packages = with pkgs; [ steam ];

  # Enable home-manager and git
  programs.home-manager.enable = true;
  programs.zsh.enable = true;

  programs.git = {
    enable = true;
    settings.user = {
      name  = "Supply12";
      email = "arseniyshtaub@gmail.com";
    };
  };

  home.packages = [
    pkgs.nerd-fonts."_3270"
  ];

  home.file.".local/share/PrismLauncher/accounts.json".text = ''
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

  home.file.".local/share/applications/Dorion.desktop".text = ''
    [Desktop Entry]
    Categories=Network;InstantMessaging;Chat;
    Exec=Dorion -p "socks5://127.0.0.1:1080"
    StartupWMClass=Dorion
    Icon=Dorion
    Name=Dorion
    Terminal=false
    Type=Application
    MimeType=x-scheme-handler/discord
    X-Desktop-File-Install-Version=0.28
    Comment=Tiny alternative Discord client
    TryExec=Dorion
    StartupNotify=true
    Keywords=dorion;discord;vencord;chat;im;vc;ds;dc;dsc;tauri;
  '';
  home.file.".local/share/applications/Dorion.desktop".force = true;
  home.file.".local/share/PrismLauncher/accounts.json".force = true;
  # home.file.".config/vesktop".source = config.lib.file.mkOutOfStoreSymlink "/home/mrcoolcola/nix_flake/home-manager/mrcoolcola/vesktop";
  # home.file.".config/alacritty".source = config.lib.file.mkOutOfStoreSymlink "/home/mrcoolcola/nix_flake/home-manager/mrcoolcola/alacritty";

  # Nicely reload system units when changing configs
  systemd.user.startServices = "sd-switch";
  #systemd.user.services.mpris-proxy.enable = true;
  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  home.stateVersion = "25.11";
}
