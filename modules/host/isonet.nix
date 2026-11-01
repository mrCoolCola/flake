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
      ${pkgs.iptables}/bin/iptables -N CREATE_AP_FWD 2>/dev/null || true
      ${pkgs.iptables}/bin/iptables -F CREATE_AP_FWD
      ${pkgs.iptables}/bin/iptables -A CREATE_AP_FWD -o ${lan} -j ACCEPT
      ${pkgs.iptables}/bin/iptables -A CREATE_AP_FWD -o ${wifi} -j ACCEPT
      ${pkgs.iptables}/bin/iptables -A CREATE_AP_FWD -j DROP
      ${pkgs.iptables}/bin/iptables -I FORWARD -i ${wifi} -j CREATE_AP_FWD
    '';
    after = [ "network.target" ];
  };
}