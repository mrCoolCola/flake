{pkgs, config, ...}:{
  services.qbittorrent = {
    enable = true;
    serverConfig = {
      Preferences = {
        WebUI = {
          AlternativeUIEnabled = true;
          Address = "127.0.0.1"; # for reverse proxy;
          RootFolder = "${pkgs.vuetorrent}/share/vuetorrent";
          Password_PBKDF2 = "DhNBNJkR0tcV30vRAL3Bbg==:FC342XTdFNPU0OjdcvhpBvwC1aHJSsF71kzX/tsaPSQ+gHWmms1qUcpTAmk4AgV8h6awCvShD3SrP6DYMFsQSA==";
        };
        AutoRun = {
          OnTorrentAdded = {
            Enabled = true;
            Program = "${config.services.bobert.package}/bin/bobert qbit_started %N";
          };
          enabled = true;
          program = "${config.services.bobert.package}/bin/bobert qbit_done %N";
        };
      };
    };
  };
}