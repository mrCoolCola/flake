{pkgs, ...}:{
  imports = [
    ./mounts.nix
    ./suspendfix.nix
    ./networks.nix
  ];

  hardware = {
    cpu.amd.updateMicrocode = true;
    xpadneo.enable = true;
    xone.enable = true;
    i2c.enable = true;
    steam-hardware.enable = true;
    bluetooth = {
      enable = true;
      package = pkgs.bluez-experimental;
      settings = {
        General = {
          Enable = "Source,Sink,Media,Socket";
          Experimental = true;
          ControllerMode = "bredr";
        };
      };
    };
  };
}