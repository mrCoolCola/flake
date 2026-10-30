{...}:{
  services.create_ap = {
    enable = true;
    settings = {
      INTERNET_IFACE = "enp0s18f0u2c2";
      WIFI_IFACE = "wlp5s0";
      SSID = "ISONET";
      PASSPHRASE = "12345678";
    };
  };
}