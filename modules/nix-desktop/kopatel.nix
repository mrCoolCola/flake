{ ... }:

{
  nix.settings = {
      substituters = [
        "ssh-ng://Laptop-NixOS"
        "ssh-ng://nix-desktop"
      ];
      trusted-public-keys = [
        "Laptop-NixOS:ZSEvdCPA1JVFzzaYcN+tQdDg+CzQiHBqasDWa8Spe8E="
        "nix-desktop.local:4mLe4OwLaMRXVOUD/QSKMj2RHibXDVU/ONoMqDywaEY="
      ];
    };
  }
