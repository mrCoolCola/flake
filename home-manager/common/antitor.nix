{ inputs, lib, config, pkgs, ... }: let
  antitor = pkgs.fetchzip {
    url = "https://k51qzi5uqu5dldod6robuflgitvj276br0xye3adipm3kc0bh17hfiv1e0hnp4.ipns.inbrowser.link/AntiTor_linux_current.zip";
    hash = "";
  }
in 
{
  home.packages = [ pkgs.unzip pkgs.lsof ]; # for autoupdater
  systemd.user.services.tor = {
    Unit = {
      Description = "Tor Portable";
      Wants = "network-online.target";
      After = "network-online.target";
    };
    Install = {
      WantedBy = [ "default.target" ];
    };
    Service = {
      Restart=always;
      WorkingDirectory="$HOME/Scripts/AntiTor";
      ExecStart="$HOME/Scripts/AntiTor/AntiTor.sh";
    };
  };
  home.file."Scripts/AntiTor".source = antitor;
}
