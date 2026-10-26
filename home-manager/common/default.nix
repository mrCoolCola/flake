
{ inputs, lib, config, pkgs, ... }: {
  imports = [  
    ./vesktop.nix
    ./vscode.nix
    ./zsh.nix
    ./remmina.nix
    ./ayugram.nix
    ./yt-dlp.nix
    ./yazi.nix
    ./freesm.nix
    ./retroshare.nix
    ./qbittorrent.nix
    ./xdg.nix
    ./redshift.nix
    ./qtox.nix
    ./git.nix
    ./fastfetch.nix
    ./mozilla/thunderbird.nix
    ./mozilla/firefox.nix
    ./kdeconnect.nix
  ];
}    
