{inputs, ...}:{
  imports = [ inputs.nixcord.homeModules.nixcord ];
  nixpkgs.config.allowUnfree = true;

  programs.nixcord = {
    enable = true;
    discord.enable = false;
    discord.phoenix = {
      enable = true;
      commandLineArgs = [
        "--proxy-server='socks5://127.0.0.1:9050'"
      ];
      sunbird = {
        enable = true;
        config.plugins = {
          call-timer.enable = true;
          # ctrl-enter-send.enable = true;
        };
      };
    };
  };
}