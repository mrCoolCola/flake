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
  services.tor = {
    # client.socksListenAddress = {
      # addr = "192.168.1.2";
      # port = 9050;
    # };
    settings.SocksPort = [ 
      "127.0.0.1:9050"  # loopback 
      "192.168.1.2:9050" # isonet
      "172.17.0.1:9050" # docker network
    ];
  };
}