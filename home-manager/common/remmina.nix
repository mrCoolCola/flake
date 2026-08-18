{ inputs, config, lib, pkgs, ...}: {
  home.packages = with pkgs; [
    remmina
  ];
  home.file = {
    ".local/share/remmina/pentyh.remmina" = {
      text = ''
        [remmina]
        encodings=
        enable-autostart=0
        name=Pentyh
        server=10.144.99.99
        protocol=VNC
        colordepth=32
        window_width=390
        password=.
        window_maximize=0
        window_height=842
        viewmode=1
      '';
      force = true;
    };
  };
}
