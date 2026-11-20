{ inputs, lib, config, pkgs, ... }: 
let
  RadialStatus = builtins.fetchurl { 
    url = "https://raw.githubusercontent.com/DiscordStyles/RadialStatus/deploy/RadialStatus.theme.css"; 
  };
in
{
  programs.vesktop = {
    enable = true;
    settings = {
      checkUpdates = false;
      arRPC = true;
      discordBranch = "stable";
    };
    # plugins = {
    #   ClearURLs.enabled = true;
    #   CallTimer.enabled = true;
    #   CopyUserURLs.enabled = true;
    #   FakeNitro.enabled = true;
    #   FixImagesQuality.enabled = true;
    #   FriendsSince.enabled = true;
    #   GameActivityToggle.enabled = true;
    #   ReadAllNotificationsButton.enabled = true;
    #   ShhikiCodeblocks.enabled = true;
    #   ShowMeYourName.enabled = true;
    #   TextReplace.enabled = true;
    #   RoleColorEverywhere.enabled = true;
    #   FixYoutubeEmbeds.enabled = true;
    # };
  };
  home.file = {
    ".local/share/applications/vesktop.desktop".force = true;
    ".local/share/applications/vesktop.desktop".text = ''
      [Desktop Entry]
      Categories=Network;InstantMessaging;Chat
      Exec=env http_proxy=socks5://127.0.0.1:9050 https_proxy=socks5://127.0.0.1:9050 vesktop --proxy-server="socks5://127.0.0.1:9050"
      GenericName=Internet Messenge
      Icon=vesktop
      Keywords=discord;vencord;electron;chat
      Name=Vesktop
      StartupWMClass=Vesktop
      Type=Application
      Version=1.4
      MimeType=x-scheme-handler/discord;
    '';
    ".config/vesktop/themes/RadialStatus.theme.css".source = RadialStatus;
  };
}
