{config, ...}:{
  services.i2pd.clientTunnels."ILITA" = {
    type = "client";
    address = "0.0.0.0";
    port = 6667;
    destination = "irc.ilita.i2p";
    destinationPort = 6667;
    keys = "irc-ilita-keys.dat";
  };
}