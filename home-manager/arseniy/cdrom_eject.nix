{...}:{
  xdg.desktopEntries.eject = {
    name = "Eject DVD-rom";
    genericName = "Toggle drive tray ejection";
    exec = "eject -T /dev/sr0";
    settings.Keywords = "dvd;cd;eject";
  };
}