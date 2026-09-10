{ inputs, config, lib, ... }:{
  programs.virt-manager.enable = true;
  users.groups.libvirtd.members = ["arseniy"];

  virtualisation = {
    podman = {
      enable = true;
      dockerCompat = true;
    };
    spiceUSBRedirection.enable = true;
    libvirtd.enable = true;
  };
}