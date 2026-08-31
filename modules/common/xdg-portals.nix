{ config, pkgs, ... }:

{
  services.dbus.enable = true;
  xdg.portal = {
    config.common.default = "kde";
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      kdePackages.xdg-desktop-portal-kde
    ];
  };
}