{ config, pkgs, ... }:

{
  # environment.systemPackages = with pkgs; [ naps2 ];
  services.printing = {
    enable = true;
    drivers = [ pkgs.pantum-driver ];
  };
  hardware.printers = {
    ensurePrinters = [{
      name = "Pantum";
      location = "Home";
      deviceUri = "dnssd://Pantum-M6500W-Series%20FFFFFF._ipp._tcp.local/?uuid=5033dd5e-c715-410a-8004-977b5646ceaa";
      model = "Pantum/Pantum-M6500W-Series.ppd";
      ppdOptions = {
        PageSize = "A4";
        cupsIPPSupplies = "true"; # i tried to see toner level
      };
    }];
    ensureDefaultPrinter = "Pantum";
  };
}
