let
  pkgs = import <nixpkgs> {};
in pkgs.mkShell {
  packages = [
    #(pkgs.python3.withPackages (python-pkgs: [
    #  python-pkgs.pandas
    #  python-pkgs.requests
    #  python-pkgs.pip
    #  python-pkgs.flask
    #  python-pkgs.psutil
    #  python-pkgs.netifaces
    #  python-pkgs.aiohttp
    #  python-pkgs.pytelegrambotapi
    #  python-pkgs.pillow
    #  python-pkgs.deluge-client
    #  python-pkgs.ifaddr
    #  python-pkgs.prettytable
    #  python-pkgs.timezonefinder
    #  python-pkgs.geopy
    #  python-pkgs.aiogram
    #  python-pkgs.socksio
    #  python-pkgs.pycountry
    #  python-pkgs.pyautogui
    #  python-pkgs.customtkinter
    #  python-pkgs.googletrans
    #  python-pkgs.keyboard
    #  python-pkgs.glom
    #]))
    pkgs.gcc
    pkgs.dbus
    pkgs.dbus.dev
    pkgs.dbus-broker
    pkgs.dbus_cplusplus
    pkgs.xdotool
    pkgs.lm_sensors
    pkgs.rustup
  ];
}
