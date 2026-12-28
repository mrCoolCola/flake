#==========================================================
#
#   ██████╗  ██████╗ ██╗  ██╗   ██╗██████╗  █████╗ ██████╗
#   ██╔══██╗██╔═══██╗██║  ╚██╗ ██╔╝██╔══██╗██╔══██╗██╔══██╗
#   ██████╔╝██║   ██║██║   ╚████╔╝ ██████╔╝███████║██████╔╝
#   ██╔═══╝ ██║   ██║██║    ╚██╔╝  ██╔══██╗██╔══██║██╔══██╗
#   ██║     ╚██████╔╝███████╗██║   ██████╔╝██║  ██║██║  ██║
#   ╚═╝      ╚═════╝ ╚══════╝╚═╝   ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝
#
#   To learn more about how to configure Polybar;
#   go to https://github.com/polybar/polybar
# 
# ==========================================================
{lib, ...}:let
  colors = {
    background     = "#00282A2E";
    background-alt = "#77373B41";
    foreground     = "#C5C8C6";
    primary        = "#1E90FF";
    secondary      = "#8ABEB7";
    alert          = "#A54242";
    disabled       = "#707880";
  };
  polybar = lib.generators.toINI {} {
    colors = colors;
    "bar/example" = {
      width = "100%";
      height = "22pt";
      radius = "0";
      background = "${colors.background}";
      foreground = "${colors.foreground}";
      line-size = "3pt";
      border-size = "0pt";
      border-color = "#00000000";
      padding-left = "0";
      padding-right = "1";
      module-margin = "1";
      separator = "";
      separator-foreground = "${colors.disabled}";
      # vertical offset 2
      font-0 = "Monofur Nerd Font;2";
      modules-left = "xworkspaces systray";
      modules-right = "xwindow gammastep xkeyboard date";
      cursor-click = "pointer";
      cursor-scroll = "ns-resize";
      enable-ipc = "true";
    };
    "module/gammastep" = {
      type = "custom/script";
      exec = "gammastep -p | grep 'temperature' | cut -f3 -d' '";
      format-prefix = "\" \"";
      interval = 0.5;
    };
    "module/systray" = {
      type = "internal/tray";
      format-margin = "8pt";
      tray-background = "#282A2E";
      tray-foreground = "${colors.foreground}";
      tray-spacing = "16pt";
    };
    "module/xworkspaces" = {
      type = "internal/xworkspaces";
      label-active = "%name%";
      label-active-background = "${colors.background-alt}";
      label-active-underline= "${colors.primary}";
      label-active-padding = "1";
      label-occupied = "%name%";
      label-occupied-padding = "1";
      label-urgent = "%name%";
      label-urgent-background = "${colors.alert}";
      label-urgent-padding = "1";
      label-empty = "%name%";
      label-empty-foreground = "${colors.disabled}";
      label-empty-padding = "1";
    };
    "module/xwindow" = {
      type = "internal/xwindow";
      label = "%title:0:30:...%";
    };
    "module/xkeyboard" = {
      type = "internal/xkeyboard";
      blacklist-0 = "num lock";
      label-layout = "%layout%";
      label-layout-foreground = "${colors.foreground}";
      label-indicator-padding = "2";
      label-indicator-margin = "1";
      label-indicator-foreground = "${colors.background}";
      label-indicator-background = "${colors.secondary}";
    };
    "module/date" = {
      type = "internal/date";
      interval = "1";
      date = "%H:%M";
      date-alt = "%Y-%m-%d (%a) %H:%M:%S";
      label = "%date%";
      label-foreground = "${colors.foreground}";
    };
    "settings" = {
      screenchange-reload = "true";
      pseudo-transparency = "false";
    };
  };
in {
  home.file.".config/polybar/config.ini".text = polybar;
}