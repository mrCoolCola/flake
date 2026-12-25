{...}:{
  services.tor = {
    client.enable = true; # слушает loopback
    settings.SocksPort = [ 
      # "192.168.1.2:9050" # isonet
      "172.17.0.1:9050" # docker network
    ];
  };
}