{ config, pkgs, ... }:

{
    environment.systemPackages = with pkgs; [
        opensnitch
        opensnitch-ui
        wireshark
        nmap
    ];
}