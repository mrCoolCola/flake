{config, pkgs, ...}:{
  home.packages = [ pkgs.yandex-disk ];
  xdg.configFile."yandex-disk/config.cfg".text = ''
    auth="${config.sops.secrets.yadisk-passwd.path}"
    dir="/home/arseniy/Yandex.Disk"
    proxy="no"
  '';
}