{ inputs, lib, config, pkgs, ...  }:

{
    environment.sessionVariables = {
        #HTTP_PROXY="socks5://192.168.0.20:1080";
        #HTTPS_PROXY="socks5://192.168.0.20:1080";
        QT_QPA_PLATFORMTHEME="qt5ct";
        PATH="$HOME/Scripts:$PATH";
        TERM="xterm";
        #STEAM_EXTRA_COMPAT_TOOLS_PATHS="${HOME}/.steam/root/compatibilitytools.d”;
    };
}