{config, ...}:let 
  ifaces = {
    wifi = "wlp5s0";
    lan = "enp0s18f0u2c2";
    internet = "enp1s0f0";
  };
in {
  services.create_ap = {
    enable = true;
    settings = {
      INTERNET_IFACE = ifaces.lan;
      WIFI_IFACE = ifaces.wifi;
      SSID = "AcorpNET";
      PASSPHRASE = builtins.readFile config.sops.secrets.isonet.path;
    };
  };
  # that is needed so host doesn`t tries to reach the internet from lan iface
  networking = {
    defaultGateway = {
      address = "192.168.0.1";
      interface = ifaces.internet;
      metric = 50;
    };
    interfaces.${ifaces.lan} = {
      ipv4.addresses = [{ address = "192.168.1.2"; prefixLength = 24; }];
      useDHCP = false;
    };
  };
}