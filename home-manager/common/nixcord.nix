{inputs, ...}:{
  imports = [ inputs.nixcord.homeModules.nixcord ];
  nixpkgs.config.allowUnfree = true;

  programs.nixcord = {
    enable = true;
    discord.enable = false;
    discord.phoenix = {
      enable = true;
      clientMod = "sunbird";
      commandLineArgs = ["--proxy-server=socks5://127.0.0.1:9050"];
    };
    config.plugins.sunbird = {
      call-timer.enable = true;
      copy-user-urls.enable = true;
      native-titlebar.enable = true;
      role-color-everywhere.enable = true;
    };
  };
}