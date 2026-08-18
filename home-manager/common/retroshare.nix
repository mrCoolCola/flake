{ inputs, lib, config, pkgs, ... }: {
  home.packages = with pkgs; [
    retroshare
  ];
  home.file.".local/share/applications/retroshare.desktop".text = ''
    [Desktop Entry]
    Encoding=UTF-8
    Version=1.0
    Name=RetroShare
    Comment=Securely communicate with your friends
    Exec=retroshare %U
    #Icon=/nix/store/hsbh2rcjcszh1808i8mdzxdmfcxnin39-retroshare-0.6.7.2/share/pixmaps/retroshare.xpm
    Icon=retroshare
    Terminal=false
    Type=Application
    Categories=Application;Network;P2P;Feed;Chat;InstantMessaging
    MimeType=x-scheme-handler/retroshare;
  '';

  # fuck i dunno how to specify path
  # home.file.".retroshare/stickers".source = "Documents/misc/stickers"; 
}
