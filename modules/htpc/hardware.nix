{ pkgs, ...}:{
  hardware = {
    enableRedistributableFirmware = true;
    # Harmless to enable both until you know what CPU is on the board.
    cpu.intel.updateMicrocode = true;
    cpu.amd.updateMicrocode = true;
    graphics = {
      enable = true;
      extraPackages = with pkgs; [
        intel-media-driver # Broadwell+ Intel iGPU, VAAPI. Drop if the board is AMD.
      ];
    };
  };
  virtualisation.vmVariant = {
    # following configuration is added only when building VM with build-vm
    nixpkgs.system = "x86_64-linux";
    virtualisation = {
      memorySize = 4096;
      cores = 6;
      graphics = true;
    };
  };
}