{...}:{
  fileSystems = {
    "/" = {
      device = "/dev/disk/by-label/NixOS-Root";
      fsType = "ext4";
      options = [ "noatime" ];
    };
    "/boot" = {
      device = "/dev/disk/by-uuid/961A-1FEE";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };
    "/data" = {
      device = "/dev/disk/by-uuid/2051d3c9-bd33-475a-9cf3-d2ec316e5ae9";
      fsType = "btrfs";
      neededForBoot = true; # sops keys are stored there
      options = [ "x-systemd.automount" "x-systemd.mount-timeout=5s" "noatime" "compress=zstd:1" "x-gvfs-show"];
    };
    "/home" = {
      device = "/dev/disk/by-label/NixOS-Home";
      fsType = "ext4";
      options = [ "noatime" ];
    };
  };
  swapDevices = [
   { device = "/dev/disk/by-label/NixOS-Swap"; }
  ];
}