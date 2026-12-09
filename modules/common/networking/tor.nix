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
      Bridge = let 
        set_sni = "sni-imitation=yandex.ru,google.com,dzen.ru,vk.com,mail.ru,ozon.ru,ya.ru,www.wildberries.ru,rutube.ru,www.avito.ru,ok.ru,vkvideo.ru";
      in [
        "webtunnel [2001:db8:b25f:7b5c:ea:7689:d15e:3389]:443 669F835F5358D33A79DDDD559A3A167B104FF3BC url=https://dsl.one.pl/X7yJZdFkZTGdQkMMclV4qdVz ver=0.0.5"
        "webtunnel [2001:db8:8f9d:7cf3:4369:a1d5:4b74:3d25]:443 1F4BB0339C869983899721E7FA0553123CE8665E url=https://osu.bloom.my.id/MHCgO86k3TqjCxxNOwAn5lRS ver=0.0.5"
        "webtunnel [2001:db8:3532:d0b6:b59e:acfb:f6ed:a40e]:443 81DCDD5A242A10CA419E7CE477DBE3BD00A9DAB0 url=https://wedo.cyou/4fdDGGRIMtLFi2bmq4rxLbti ver=0.0.4"
        "webtunnel [2001:db8:243b:a5c9:7728:ccef:745a:e1ee]:443 B94C563110B9AFD1727F742EB614B09DA8DC2A74 url=https://encyclical.org/3UhGoU2otI1enSBtW8l4inE0 ver=0.0.4"
      ];
    };
  };
}