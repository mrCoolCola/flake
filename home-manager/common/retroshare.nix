{ inputs, lib, config, pkgs, ... }: {
  home.packages = with pkgs; [
    retroshare
  ];

  # fuck i dunno how to specify path
  # home.file.".retroshare/stickers".source = "Documents/misc/stickers"; 
}
