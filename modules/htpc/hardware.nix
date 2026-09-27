{ pkgs, ...}:{
  hardware = {
    enableRedistributableFirmware = true;
    cpu.intel.updateMicrocode = true;
    graphics = {
      enable = true;
      extraPackages = with pkgs; [
        intel-vaapi-driver # Sandy Bridge intel
      ];
    };
  };
  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "i965";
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
  boot = { 
    loader.systemd-boot.enable = true;
    # Do NOT write boot entries into NVRAM — you're not booted on the target
    # board. bootctl falls back to EFI/BOOT/BOOTX64.EFI, which any firmware
    # will pick up as a removable-media boot entry.
    loader.efi.canTouchEfiVariables = false;
    initrd.availableKernelModules = [
      # Actual stuff from nixos-generate-config: 
      "ehci_pci" "ahci" "usb_storage" "usbhid" "sd_mod" "sr_mod" "sdhci_pci"
      # Harmless on the real board: nothing binds and they're never loaded.
      "virtio_pci" "virtio_blk" "virtio_scsi" "virtio_net"
    ];
    kernelModules = [ "kvm-intel" ];
    kernelParams = [ "video=LVDS-1:D" ]; # disable LVDS-1 (internal display) cuz i dont have one
    kernelPackages = pkgs.linuxPackages_latest;
  };
  powerManagement.cpuFreqGovernor = "schedutil";
  zramSwap.enable = true; # Creates a zram block device and uses it as a swap device
  systemd.oomd.enable = true; # Out-of-memory process killer
}