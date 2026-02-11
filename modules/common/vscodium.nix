{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    (vscode-with-extensions.override {
      vscodeExtensions = with vscode-extensions; [
        bbenoist.nix
        ms-python.python
        tal7aouy.icons
        ritwickdey.liveserver
        leonardssh.vscord
        esbenp.prettier-vscode
        # ms-vsliveshare.vsliveshare
        rust-lang.rust-analyzer
        tamasfe.even-better-toml
        # vscode-extensions.pkief.material-icon-theme
        ms-vscode-remote.remote-ssh
      ] ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
        {
          name = "kanagawa";
          publisher = "qufiwefefwoyn";
          version = "1.5.1";
          sha256 = "sha256-AGGioXcK/fjPaFaWk2jqLxovUNR59gwpotcSpGNbj1c=";
        }
        # {
          # name = "fill-labs";
          # publisher = "dependi";
          # version = "0.7.21";
          # sha256 = "";
        # }
      ];
    })
  ];
}
