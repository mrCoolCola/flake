{ pkgs, ... }: {
  home.packages = [ pkgs.ayugram-desktop ];
  home.file.".local/share/AyuGramDesktop/tdata/shortcuts-custom.json".text = ''
  [
    // Keybinds for switching accounts
    {
      "command": "account1",
      "keys": "ctrl+alt+1"
    },
    {
      "command": "account2",
      "keys": "ctrl+alt+2"
    },
    {
      "command": "account3",
      "keys": "ctrl+alt+3"
    },
    // Keybinds for switching folders
    {
      "command": "all_chats",
      "keys": "alt+1"
    },
    {
      "command": "folder1",
      "keys": "alt+2"
    },
    {
      "command": "folder2",
      "keys": "alt+3"
    },
    {
      "command": "folder3",
      "keys": "alt+4"
    },
    {
      "command": "folder4",
      "keys": "alt+5"
    },
    {
      "command": "folder5",
      "keys": "alt+6"
    },
    {
      "command": "folder6",
      "keys": "alt+7"
    },
    {
      "command": "folder7",
      "keys": "alt+8"
    },
    {
      "command": "folder8",
      "keys": "alt+9"
    } 
  ]
  '';
  home.file.".local/share/applications/com.ayugram.desktop.desktop".text = ''
    [Desktop Entry]
    Name=AyuGram Desktop
    Comment=Desktop version of AyuGram - ToS breaking Telegram client
    TryExec=env LD_PRELOAD=$HOME/Scripts/libtelegram-gicon-shim.so AyuGram
    Exec=env LD_PRELOAD=$HOME/Scripts/libtelegram-gicon-shim.so env DESKTOPINTEGRATION=1 AyuGram -- %U
    Icon=com.ayugram.desktop
    Terminal=false
    StartupWMClass=AyuGram
    Type=Application
    Categories=Chat;Network;InstantMessaging;Qt;
    MimeType=x-scheme-handler/tg;x-scheme-handler/tonsite;
    Keywords=tg;chat;im;messaging;messenger;sms;telegram;tdesktop;
    Actions=quit;
    DBusActivatable=true
    SingleMainWindow=true
    X-GNOME-UsesNotifications=true
    X-GNOME-SingleWindow=true
    [Desktop Action quit]
    Exec=env LD_PRELOAD=$HOME/Scripts/libtelegram-gicon-shim.so AyuGram -quit
    Name=Quit AyuGram
    Icon=application-exit
  '';
}
