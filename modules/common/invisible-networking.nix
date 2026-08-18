{ config, pkgs, ... }:

{
  services = {
    zerotierone = {
      enable = true;
      joinNetworks = [
        "c7c8172af1d8956c"
      ];
    };
    i2pd = {
      enable = true;
      # addressbook.subscriptions = [
      #   "http://reg.i2p/hosts.txt"
      #   "http://identiguy.i2p/hosts.txt"
      #   "http://stats.i2p/cgi-bin/newhosts.txt"
      #   "http://rus.i2p/hosts.txt"
      # ];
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
        http = {
          enabled = true; 
          # port = 4444; 
          # address = "127.0.0.1";
        };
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
    kubo = {
      enable = false;
    };
    yggdrasil = {
      enable = true;
      # Базовая конфигурация, аналогичная сгенерированной на Arch
      settings = {
        # Генерируем новые ключи для этой ноды
        GeneratePrivateKey = true;
        Peers = [
          # Указываем адрес вашего сервера на Arch Linux в локальной сети!
          # Формат: "tcp://IP_СЕРВЕРА_ARCH:порт"
          "tls://192.168.0.25:5555"
          "tcp://192.168.0.25:5556"
          "tcp://yggno.de:18226"
          "tls://yggno.de:18227"
          "tcp://188.225.9.167:18226"
          "tls://188.225.9.167:18227"
          "tcp://89.44.86.85:65535"
          "quic://89.44.86.85:65535"
          "tcp://[2a09:5302:ffff::132a]:65535"
          "quic://[2a09:5302:ffff::132a]:65535"
          "tcp://94.156.181.85:65535"
          "quic://94.156.181.85:65535"
          "tcp://45.147.200.202:12402"
          "tcp://[2a00:b700::a:279]:12402"
          "tls://45.147.200.202:443"
          "tls://[2a00:b700::a:279]:443"
          "tcp://45.95.202.21:12403"
          "tcp://[2a09:5302:ffff::992]:12403"
          "tls://45.95.202.21:443"
          "tls://[2a09:5302:ffff::992]:443"
          "tcp://ip6.01.msk.ru.dioni.su:9002"
          "tls://ip6.01.msk.ru.dioni.su:9003"
          "quic://ip6.01.msk.ru.dioni.su:9002"
          "ws://ip6.01.msk.ru.dioni.su:9004"
          "tcp://ip4.01.msk.ru.dioni.su:9002"
          "tls://ip4.01.msk.ru.dioni.su:9003"
          "quic://ip4.01.msk.ru.dioni.su:9002"
          "ws://ip4.01.msk.ru.dioni.su:9004"
          "tcp://box.paulll.cc:13337"
          "tls://box.paulll.cc:13338"
          "tcp://srv.itrus.su:7991"
          "tls://srv.itrus.su:7992"
          "quic://srv.itrus.su:7993"
          "ws://srv.itrus.su:7994"
        ];
        # Остальные настройки можно оставить по умолчанию
      };
    };
  };
}
