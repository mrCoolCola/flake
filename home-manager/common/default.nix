
{ inputs, lib, config, pkgs, ... }: {
  imports = [  
    ./vscode.nix
    ./remmina.nix
    ./ayugram.nix
    ./freesm.nix
    ./retroshare.nix
    ./qbittorrent.nix
    ./xdg.nix
    ./redshift.nix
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
