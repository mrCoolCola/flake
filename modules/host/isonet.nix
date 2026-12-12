{config, ...}:let 
  wifi = "wlp5s0";
  lan = "enp0s18f0u2c2";
  homenet = "enp1s0f0";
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
  networking.defaultGateway = {
    address = "192.168.0.1";
    interface = homenet;
  };
}