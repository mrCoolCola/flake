{lib, ...}:{
  home.file.".config/picom/picom.conf".text = ''
    fade-in-step = 0.03;
    fade-out-step = 0.04;
    vsync = true;
    backend = "glx";
    blur: {
      method = "dual_kawase";
    }
    blur-background-exclude = [
      "class_g = 'screenshot'",
      "class_i = 'screenshot'",
      "name = 'screenshot'",
    ];
    wintypes:
    {
      tooltip = { blur-background = false; };
      popup_menu = { blur-background = false; };
      dropdown_menu = { blur-background = false; };
      utility = { blur-background = false; };
      splash = { blur-background = false; };
    };
    blur-background = true;
  '';
}