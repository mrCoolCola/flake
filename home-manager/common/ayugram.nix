{ inputs, lib, config, pkgs, ... }: {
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
}
