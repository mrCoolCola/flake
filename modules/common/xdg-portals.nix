{ config, pkgs, ... }:

{
  services.dbus.enable = true;
  xdg.portal.config.common.default = "*";
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
    ];
  };
}