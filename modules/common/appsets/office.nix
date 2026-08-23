{ config, pkgs, ... }:{
  environment.systemPackages = with pkgs; [
    libreoffice-qt
    hunspell
    hunspellDicts.en-us
    hunspellDicts.ru-ru
  ];
}