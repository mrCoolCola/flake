{pkgs, lib, config, ...}:{
  environment.systemPackages = with pkgs; [ webtunnel ];
  services.tor = rec {
    enable = true;
    client.enable = true;
    relay.onionServices = lib.mkMerge [
      {}
      (lib.optionalAttrs (!builtins.elem config.networking.hostName [ "host" "htpc" ]) {
        "retroshare" = {
          map = [{ port = 32111; target = { addr = "127.0.0.1"; port = 32111; };}];
          path = "/var/lib/tor/retroshare/";
        };
      })
    ];
    settings = {
      UseBridges = true;
      ClientTransportPlugin = "webtunnel exec ${pkgs.webtunnel}/bin/client";
      HTTPTunnelPort = [ 8118 ];
      Bridge = [
        "webtunnel [2001:db8:61d8:dd06:ee48:5658:1005:8c1a]:443 ED7E43FDFA82588D3E01B713F649C5C00C452B0A url=https://mdapi.ch/api/v1/proxy/U84is7V9U8rB0ZgnWKfs65lmwsvprN9x ver=0.0.5"
        "webtunnel [2001:db8:b25f:7b5c:ea:7689:d15e:3389]:443 669F835F5358D33A79DDDD559A3A167B104FF3BC url=https://dsl.one.pl/X7yJZdFkZTGdQkMMclV4qdVz ver=0.0.5"
        "webtunnel [2001:db8:dee9:5852:b4dc:7e14:21bd:c99b]:443 8ADF1761FA735FDD763781BB94A16EAB64A1CF6C url=https://app01.oneclickhost.eu/WJSgXJRlNnMStkuLZygVJ7lo ver=0.0.6"
        "webtunnel [2001:db8:d0f2:6cd4:8630:8185:18d2:a5c]:443 5A94C0CDB0ED58681BDAA8FDBC53F5C9E32058F8 url=https://beefstrognoff.com/xRiEjTMRdkc9l7vrlASBmOus ver=0.0.4"
        "webtunnel [2001:db8:11d3:d5e7:2939:8453:7baf:868f]:443 531640559965FB7501EB5C006018F61D1E9FA1BB url=https://cdn-34.triplebit.dev/Aec3euCh4ux3deij ver=0.0.2"
        "webtunnel [2001:db8:bad7:aa4e:b377:ef9:a240:3ea7]:443 1111AB3396A89F0DE820B79D200AEB0169AF1020 url=https://littlepress8.dns.navy/H00mpIE5gKaqO2PuxMPhcSVC ver=0.0.7"
        "webtunnel [2001:db8:1481:590d:e9ab:55b:3a06:df55]:443 1E9F2890F94050820C95062273D6F1F547FD7EA4 url=https://test.jigolojohn.com/EpTdtesD5IbUn2pytNRlMJV0 ver=0.0.7"
        "webtunnel [2001:db8:ad01:2031:5e4f:149f:50da:542e]:443 55975C16B90225C762A211CE9C480A5F1A8E2B66 url=https://kidcoral.com/iVOop90Hv3EkDLVC7uBnkHyp ver=0.0.7"
        "webtunnel [2001:db8:db93:b227:b085:2fb2:6699:3758]:443 789B099E0EEDC1965A2D3B824520CD38F98E3EC5 url=https://0016100.xyz/o0uXxHSvpyHlz6bhmT9bx90U ver=0.0.7"
      ];
    };
  };
}