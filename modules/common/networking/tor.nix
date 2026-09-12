{pkgs, lib, ...}:{
  environment.systemPackages = with pkgs; [ webtunnel ];
  services.tor = {
    enable = true;
    client.enable = true;
    relay.onionServices = {
      "retroshare" = {
        map = [{ port = 32111; target = { addr = "127.0.0.1"; port = 32111; };}];
        path = "/var/lib/tor/retroshare/";
      };
    };
    settings = {
      UseBridges = true;
      ClientTransportPlugin = "webtunnel exec ${pkgs.webtunnel}/bin/client";
      Bridge = [
        "webtunnel [2001:db8:bb9d:97fd:ed39:10a0:2f60:73b3]:443 3068C8728C4FCBFD3AD9E0AE1CBBF69F7DEBE7E6 url=https://drive.gehenna.cz/9F2A77B13C ver=0.0.6"
        "webtunnel [2001:db8:9830:b7ec:bb37:f12:ec5f:aace]:443 67DFB4E30EF8CC5EFD87CC066D919D12DEDB5170 url= ver=0.0.4"
      ];
    };
  };
}