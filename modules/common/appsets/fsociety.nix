{ config, pkgs, ... }:

{
    environment.systemPackages = with pkgs; [
        opensnitch
        opensnitch-ui
        nmap
        zenmap
        exiftool
    ];
    programs.wireshark.enable = true;
}