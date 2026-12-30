# My NixOS flake

A multi-host flake for declarative management of my desktop, laptop and a homelab.
It uses:
- [home-manager](https://github.com/nix-community/home-manager) for managing the environment of users
- [sops-nix](https://github.com/Mic92/sops-nix) + [age](https://github.com/FiloSottile/age) for post-quantum secrets
- [nixcord](https://github.com/4evy/nixcord) for declarative installation of Discord Phoenix

## Outputs

| Name | |
| --- | --- |
| `nixosConfigurations.cola-desk` | My desktop PC with i3 |
| `nixosConfigurations.cola-ptop` | My laptop with XFCE |
| `nixosConfigurations.host` | My homelab with my [Telegram bot](https://github.com/bobert),<br>my [website](https://github.com/mrCoolCola/http), Jellyfin and many others |
| `nixosConfigurations.htpc` | My home-theater PC |

## File structure

```
├── home-manager    # Folder for home-manager configuration of users
│   ├── arseniy     # cola-desk main user
│   ├── common
│   ├── htpc
│   └── mrcoolcola  # cola-ptop main user
├── modules         # Folder for NixOS configuration for each host
│   ├── cola-desk
│   ├── cola-ptop
│   ├── common
│   ├── host
│   └── htpc
└── secrets         # Folder for machine-specific age-encrypted secrets
    ├── cola-desk
    ├── cola-ptop
    └── host
```