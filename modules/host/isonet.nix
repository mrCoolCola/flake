{config, pkgs, ...}:let 
  wifi = "wlp5s0";
  lan = "enp0s18f0u2c2";
in {
  services.create_ap = {
    enable = true;
    settings = {
      INTERNET_IFACE = lan;
      WIFI_IFACE = wifi;
      SSID = "ISONET";
      PASSPHRASE = builtins.readFile config.sops.secrets.isonet.path;
    };
  };
  # isolate ap from other interfaces
  systemd.services.create_ap = {
    postStart = ''
      ${pkgs.iptables}/bin/iptables -I FORWARD -i ${wifi} ! -o ${lan} ! -o ${wifi} -j DROP
      ${pkgs.iptables}/bin/ip6tables -I FORWARD -i ${wifi} ! -o ${lan} ! -o ${wifi} -j DROP
    '';
    after = [ "network.target" ];
  };
}