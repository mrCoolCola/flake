{...}:{
  services.i2pd = {
    enable = true;
    clientTunnels = {
      "i2pcraft" = {
        type = "client";
        address = "127.0.0.1";
        port = 25565;
        destination = "abnrfgqqsoy6d3dlc7dzq64c5uir5vd7hxy7s7weo6qvmzigf34a.b32.i2p";
        keys = "i2pcraft-keys.dat";
        enable = true;
      };
    };
    serverTunnels = {
      "retroshare" = {
        type = "server";
        host = "127.0.0.1";
        port = 6263;
        inPort = 6263;
        keys = "retroshare-keys.dat";
        enable = true;
      };
    };
    settings = {
      meshnets.yggdrasil = true;  
      http.enabled = true; 
      socksproxy = {
        enabled = true;
        port = 4447;
        address = "127.0.0.1";
      };
      sam = {
        enabled = true;
        port = 7656;
        address = "127.0.0.1";
      };
      i2pcontrol = {
        enabled = true;
        address = "127.0.0.1";
        port = 7650;
      };
    };
  };
}