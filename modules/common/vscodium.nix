{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    (vscode-with-extensions.override {
      vscode = vscodium;
      vscodeExtensions = with vscode-extensions; [
        bbenoist.nix
        ms-python.python
        ms-azuretools.vscode-docker
        ms-vscode-remote.remote-ssh
        tal7aouy.icons
        ritwickdey.liveserver
        leonardssh.vscord
        esbenp.prettier-vscode
        # ms-vsliveshare.vsliveshare
        rust-lang.rust-analyzer
        tamasfe.even-better-toml
        # vscode-extensions.pkief.material-icon-theme
      ] ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
        {
          name = "remote-ssh-edit";
          publisher = "ms-vscode-remote";
          version = "0.47.2";
          sha256 = "1hp6gjh4xp2m1xlm1jsdzxw9d8frkiidhph6nvl24d0h8z34w49g";
        }
        {
          name = "kanagawa";
          publisher = "qufiwefefwoyn";
          version = "1.5.1";
          sha256 = "sha256-AGGioXcK/fjPaFaWk2jqLxovUNR59gwpotcSpGNbj1c=";
        }
        # {
        #   name = "fill-labs";
        #   publisher = "dependi";
        #   version = "0.7.21";
        #   sha256 = "";
        # }
      ];
    })
  ];
}
