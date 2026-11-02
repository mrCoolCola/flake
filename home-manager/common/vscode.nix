{ pkgs, ... }:
let
  username = "arseniy";
  homeDirectory = "/home/arseniy";
  flake_path = "/home/${username}/nixos-config";
in
{
    home.packages = with pkgs; [
        nixfmt
        nil
        # lix
        (vscode-with-extensions.override {
        vscodeExtensions = with vscode-extensions; [
            christian-kohler.path-intellisense
            jnoortheen.nix-ide
            ms-python.python
            tal7aouy.icons
            ritwickdey.liveserver
            leonardssh.vscord
            esbenp.prettier-vscode
            rust-lang.rust-analyzer
            tamasfe.even-better-toml
            ms-vscode-remote.remote-ssh

        ] ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
            {
                name = "kanagawa";
                publisher = "qufiwefefwoyn";
                version = "1.5.1";
                sha256 = "sha256-AGGioXcK/fjPaFaWk2jqLxovUNR59gwpotcSpGNbj1c=";
            }
            {
                name = "vscode-pets";
                publisher = "tonybaloney";
                version = "1.36.0";
                sha256 = "sha256-KwM143K58E85c8WKAaHN+tlAeUUO+0sR+byjS71Zj3g=";
            }
            {
                name = "vscode-github-actions";
                publisher = "GitHub";
                version = "0.32.3";
                sha256 = "sha256-BYRiFiyynU0iNB2RLBXc+iGUd0sekvww/LoabKPJGr0=";
            }
          ];
        })
    ];
    home.file.".config/Code/User/settings.json" = {
        text = ''
            {
                "workbench.iconTheme": "icons",
                "git.autofetch": true,
                "git.enableSmartCommit": true,
                "git.confirmSync": false,
                "chat.disableAIFeatures": true,
                "editor.fontFamily": "'Monofur Nerd Font', Regular",
                "editor.fontSize": 16,
                "terminal.integrated.fontSize": 16,
                "terminal.integrated.lineHeight": 0.8,
                "terminal.integrated.fontFamily": "'3270 Nerd Font', Regular",
                "terminal.integrated.enableImages": true,
                "nix.enableLanguageServer": true,
                "nix.serverPath": "nil"
            }
        '';
        force = true;
    };
}