{config, ...}:let 
  wifi = "wlp5s0";
  lan = "enp0s18f0u2c2";
in {
  services.create_ap = {
    enable = true;
    settings = {
      INTERNET_IFACE = lan;
      WIFI_IFACE = wifi;
      SSID = "AcorpNET";
      PASSPHRASE = builtins.readFile config.sops.secrets.isonet.path;
    };
  };
  services.tor.client = {
    transparentProxy = {
      enable = true;
      addr = "192.168.1.2";
      port = 9055;
    };
    socksListenAddress = {
      addr = "192.168.1.2";
      port = 9050;
    };
  };
}