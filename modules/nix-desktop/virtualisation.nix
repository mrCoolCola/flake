{ pkgs, ... }:let 
  default_network = pkgs.writeText "default_network.xml" ''
    <network>
      <name>default</name>
      <uuid>25f7e8c4-5f9e-4446-bf83-ede560f7dcc9</uuid> # obyazyatelno
      <description>Default network with disabled dns, declarated in Nix.</description>
      <forward mode="nat">
        <nat>
          <port start="1024" end="65535"/>
        </nat>
      </forward>
      <bridge name="virbr0" stp="on" delay="0"/>
      <mac address="52:54:00:e9:61:e1"/>
      <dns enable="no"/>
      <ip address="192.168.122.1" netmask="255.255.255.0">
        <dhcp>
        <range start="192.168.122.2" end="192.168.122.254"/>
        </dhcp>
      </ip>
    </network>
  '';
in {
  programs.virt-manager.enable = true;
  users.groups.libvirtd.members = ["arseniy"];

  virtualisation = {
    podman = {
      enable = true;
      dockerCompat = true;
    };
    spiceUSBRedirection.enable = true;
    # libvirtd.enable = true; # managed by NixVirt flake defined down there 
    libvirt = {
      enable = true;
      connections."qemu:///system".networks = [{
        definition = default_network;
        active = true;
      }];
    };
  };
}