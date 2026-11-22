{...}:{
  services.yggdrasil = {
    enable = true;
    settings = {
      GeneratePrivateKey = true;
      Peers = [
        ## Новосибирск
        "quic://novosibirsk.mie.foundation:9952"
        "tcp://37.192.232.33:8080"
        "tls://37.192.232.33:442"
        "tcp://yg-ovb.magicum.net:32332"
        "tls://yg-ovb.magicum.net:32333"
        ## СПБ
        "tcp://box.paulll.cc:13337"
        "tls://box.paulll.cc:13338"
        ## Москва
        "wss://assets.route172.de:443/api/request/media?key=00000000000da547036a01860a9e3a0476a525415801ec34f4e5b59fd6055b88"
        "tcp://ru2.cert.dev:7040"
        "tls://ru2.cert.dev:7041"
        "quic://ru2.cert.dev:7042"
        "ws://ru2.cert.dev:7043"
        "tcp://mskaeza.i113d.ru:12631"
        "tls://mskaeza.i113d.ru:12632"
        "quic://mskaeza.i113d.ru:12633"
        "ws://mskaeza.i113d.ru:12634"
      ];
      # Остальные настройки можно оставить по умолчанию
    };
  };
}