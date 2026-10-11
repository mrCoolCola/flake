{pkgs, config, ...}: let 
  mypage = builtins.fetchGit {
    url = "https://github.com/mrCoolCola/http.git";
    ref = "main";
    rev = "cbda73b930d3a851eec66d6d0352064c6e5934f7";
  };
in {
  # https://wiki.nixos.org/wiki/Caddy
  services.caddy = {
    enable = true;
    package = pkgs.caddy;
    configFile = pkgs.writeText "Caddyfile" (builtins.readFile ./Caddyfile);
  };
  systemd.tmpfiles.rules = [
    "d /srv 0755 root -"
  ];
  system.activationScripts = {
    httpRepo = ''
      rm -rf /srv/http
      ln -s ${mypage} /srv/http
      chown caddy:caddy /srv/http -R
    '';
    keys_install = ''
      /run/current-system/sw/bin/cp ${config.sops.secrets.eepsite.path} /var/lib/i2pd/mrcoolcola.dat
      /run/current-system/sw/bin/cp ${config.sops.secrets.onion-key.path} ${config.services.tor.relay.onionServices."website".path}/hs_ed25519_secret_key
      /run/current-system/sw/bin/rm -rf ${config.services.tor.relay.onionServices."website".path}/hs_ed25519_public_key
      /run/current-system/sw/bin/rm -rf ${config.services.tor.relay.onionServices."website".path}/hostname
    '';
  };
  # ../common/networking/i2pd.nix
  services.i2pd.serverTunnels.mrcoolcola = {
    enable = true;
    keys = "mrcoolcola.dat";
    host = "127.0.0.1";
    port = 80;
  };
  # ../common/networking/tor.nix
  services.tor.relay.onionServices."website" = {
    map = [{ port = 80; target = { addr = "127.0.0.1"; port = 80; };}];
    path = "/var/lib/tor/website/";
  };
  # ../common/networking/yggdrasil.nix
  services.yggdrasil.settings.PrivateKeyPath = config.sops.secrets.ygg-key.path;
}