
{ inputs, lib, config, pkgs, ... }: {
  imports = [  
    ./vscode.nix # plugins and configuration
    ./remmina.nix
    ./ayugram.nix
    ./freesm.nix # OreUI theme
    ./retroshare.nix
    ./qbittorrent.nix # custom I2P profile
    ./xdg.nix
    ./gammastep.nix # night light
    ./qtox.nix
    ./fastfetch.nix
    ./mozilla/thunderbird.nix
    ./mozilla/firefox.nix
    ./kdeconnect.nix
    ./nixcord.nix

    ./cli/git.nix
    ./cli/yazi.nix
    ./cli/yt-dlp.nix
    ./cli/zsh.nix
  ];
}    
