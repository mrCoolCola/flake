{ config, pkgs, ... }:

{
  fonts.packages = with pkgs; [
    nerd-fonts.gohufont
    nerd-fonts.droid-sans-mono   
    nerd-fonts.monofur
    noto-fonts-color-emoji
    noto-fonts-cjk-serif   
    noto-fonts-cjk-sans
    noto-fonts-emoji-blob-bin
    noto-fonts
    corefonts
    cm_unicode
    liberation_ttf
    departure-mono
    nerd-fonts."_3270"
    monocraft
  ];
}

