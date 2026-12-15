{lib, ...}:{
  networking.useDHCP = lib.mkDefault true;
  systemd.network = {
    links = {
      "10-dlink" = {
        matchConfig.PermanentMACAddress = "ec:9a:0c:13:96:9f";
        linkConfig.Name = "dlink";
      };
      "20-lan" = {
        matchConfig.PermanentMACAddress = "74:56:3c:fe:11:d1";
        linkConfig.Name = "lan";
      };
      "30-wlan" = {
        matchConfig.PermanentMACAddress = "5c:e4:2a:19:3b:fb";
        linkConfig.Name = "wlan";
      };
    };
    networks = {
      "10-lan" = {
        matchConfig.Name = "lan";
        networkConfig.DHCP = "yes";
        routes = [
          { Gateway = "_dhcp"; Metric = 10; }   # приоритетный
        ];
      };
      "20-dlink" = {
        matchConfig.Name = "dlink";
        networkConfig.DHCP = "yes";
        routes = [
          { Gateway = "_dhcp"; Metric = 20; }
        ];
      };
    };
  };
}