# This is your home-manager configuration file
# Use this to configure your home environment (it replaces ~/.config/nixpkgs/home.nix)
{ inputs, lib, config, pkgs, ... }: 
let
  username = "mrcoolcola";
  flake_path = "/home/${username}/nix_flake/";
  variables = {
    PATH = "$HOME/Scripts:$PATH";
    FZF_DEFAULT_OPTS = "--color=spinner:#81A1C1,hl:#616E88,fg:#D8DEE9,header:#616E88,info:#81A1C1,pointer:#81A1C1,marker:#81A1C1,fg+:#D8DEE9,prompt:#81A1C1,hl+:#81A1C1";
  };
in
{
  # You can import other home-manager modules here
  imports = [
    ../common
    ./xfce.nix
  ];

  #sops = {
  #  age.keyFile = "/home/${username}/.config/sops/age/keys.txt"; # must have no password!
  #  defaultSopsFile = ../../.sops.yaml;
  #  secrets = {
  #    "yadisk-passwd" = {
  #      sopsFile = ../../secrets/yadisk-passwd.yaml;
  #      mode = "0400";
  #    };
  #    "irc_passwd" = {
  #      sopsFile = ../../secrets/irc_passwd.yaml;
  #      mode = "0400";
  #    };
  #  };
  #};

  # TODO: Set your username
  home = {
    username = "mrcoolcola";
    homeDirectory = lib.mkDefault "/home/mrcoolcola";
    enableNixpkgsReleaseCheck = false;
    packages = [ 
      pkgs.unzip
      pkgs.lsof
      pkgs.qalculate-qt
      pkgs.kdePackages.qrca
    ];
    file = {
      ".config/alacritty".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}home-manager/mrcoolcola/dotfiles/alacritty";
      # ".config/DeltaChat/accounts/112912d2-840e-4347-9b9c-66bc5a30528e/stickers/".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}home-manager/common/stickers";
      ".config/fastfetch".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/common/dotfiles/fastfetch";
      ".config/syncthingtray.ini".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/mrcoolcola/dotfiles/syncthingtray.ini";
      #".config/halloy".source = config.lib.file.mkOutOfStoreSymlink "${flake_path}/home-manager/common/dotfiles/halloy";
      #".config/halloy/password".source = config.sops.secrets.irc_passwd.path;
    };
  };
  
  programs = {
    home-manager.enable = true;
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
