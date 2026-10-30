{lib, ...}:{
  services.tor = {
    enable = true;
    client.enable = lib.mkForce false;
    settings = {
      SOCKSPort = [
        { addr = "127.0.0.1"; port = 9050; }
        { addr = "192.168.1.2"; port = 9050; }
      ];
      TransPort = [
        { addr = "192.168.1.2"; port = 9055; }
      ];
    };
  };
}