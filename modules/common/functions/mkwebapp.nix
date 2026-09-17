# usage example
# {...}: let 
#   webappmodule = import ../common/functions/mkwebapp.nix { inherit pkgs lib; };
#   webApps = map webappmodule.mkWebApp [ ];
# in 
{ pkgs, lib }:
rec {
  mkWebApp =
    { id
    , name
    , url
    , icon ? "applications-multimedia"
    , scale ? "1.5"
    , extraFlags ? [ ]
    }:
    let
      launcher = pkgs.writeShellScript "webapp-${id}" ''
        exec ${pkgs.google-chrome}/bin/google-chrome-stable \
          --app=${lib.escapeShellArg url} \
          --start-fullscreen \
          --ozone-platform-hint=auto \
          --force-device-scale-factor=${scale} \
          --class=webapp-${id} \
          ${lib.escapeShellArgs extraFlags} "$@"
      '';
    in
    pkgs.makeDesktopItem {
      name = "webapp-${id}";
      desktopName = name;
      exec = "${launcher}";
      inherit icon;
      categories = [ "AudioVideo" "Video" ];
      startupWMClass = "webapp-${id}";
    };
}