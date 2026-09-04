{ inputs, config, pkgs, lib, ... }:{
  imports = [
    inputs.NixVirt.nixosModules.default
  ];
  programs.virt-manager.enable = true;
  users.groups.libvirtd.members = ["arseniy"];
  virtualisation.spiceUSBRedirection.enable = true;
  virtualisation.libvirtd.enable = true;
  virtualisation.libvirt.connections."qemu:///session".networks = {
    "default" = {
      definition = ''
        <network>
          <name>default</name>
          <forward mode="nat">
            <nat>
              <port start="1024" end="65535"/>
            </nat>
          </forward>
          <bridge name="virbr0" stp="on" delay="0"/>
          <dns enable="no"/>
          <ip address="192.168.122.1" netmask="255.255.255.0">
            <dhcp>
              <range start="192.168.122.2" end="192.168.122.254"/>
            </dhcp>
          </ip>
        </network>
      '';
      active = true;
    };
  };
}