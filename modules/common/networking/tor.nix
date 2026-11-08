{pkgs, lib, config, ...}:{
  environment.systemPackages = with pkgs; [ webtunnel ];
  services.tor = rec {
    enable = true;
    client.enable = true;
    relay.onionServices = lib.mkMerge [
      {
      
      }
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
      Bridge = [
        "webtunnel [2001:db8:c934:3cba:7cd2:7e56:c8c9:40a6]:443 412F21AAD09FA4F83AD52186458466BEC5D27795 sni-imitation=yandex.ru,google.com,dzen.ru,vk.com,mail.ru,ozon.ru,ya.ru,www.wildberries.ru,rutube.ru,www.avito.ru,ok.ru,vkvideo.ru url=https://cdn-45.triplebit.dev/yaux5diphu8Meiqu ver=0.0.2"
        "webtunnel [2001:db8:d6a2:b451:2d12:110f:9b9d:1c6f]:443 6A0ED48A07E9CAD0136BAC88F48FE021A806341A sni-imitation=yandex.ru,google.com,dzen.ru,vk.com,mail.ru,ozon.ru,ya.ru,www.wildberries.ru,rutube.ru,www.avito.ru,ok.ru,vkvideo.ru url=https://2rg94buxxjsr3mps.myfritz.net/webtunnel-secret-c88aa1d074e37cadd3f6c7f1 ver=0.0.5"
        "webtunnel [2001:db8:db93:b227:b085:2fb2:6699:3758]:443 23710B81797F7F158D0BADE5ABF8937F9FA8A1E6 sni-imitation=yandex.ru,google.com,dzen.ru,vk.com,mail.ru,ozon.ru,ya.ru,www.wildberries.ru,rutube.ru,www.avito.ru,ok.ru,vkvideo.ru url=https://0016100.xyz/o0uXxHSvpyHlz6bhmT9bx90U ver=0.0.4"
        "webtunnel [2001:db8:289b:84cd:4be3:77f1:1cdd:9cb1]:443 D71C8E9C2180D2F35DEBF4A39BFCA6972F076D1C sni-imitation=yandex.ru,google.com,dzen.ru,vk.com,mail.ru,ozon.ru,ya.ru,www.wildberries.ru,rutube.ru,www.avito.ru,ok.ru,vkvideo.ru url=https://streaming.the-forgotten-tales.com/gz9X1VBgl0r1Xfx3dHdNl5Tl ver=0.0.5"
      ];
    };
  };
}