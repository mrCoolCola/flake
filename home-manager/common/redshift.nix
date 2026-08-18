{ lib, ... }: {
  services.redshift = {
    enable = true;
    temperature = {
      day = 6500;
      night = 3500;
    };
    dawnTime = "6:00-7:45";
    duskTime = "21:00-22:10";
    tray = false;
  };
}