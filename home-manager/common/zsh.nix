{ inputs, lib, config, pkgs, ... }: 
let
  variables = {
    PATH = "$HOME/Scripts:$PATH";
    FZF_DEFAULT_OPTS = "--color=spinner:#81A1C1,hl:#616E88,fg:#D8DEE9,header:#616E88,info:#81A1C1,pointer:#81A1C1,marker:#81A1C1,fg+:#D8DEE9,prompt:#81A1C1,hl+:#81A1C1";
  };
in
{
    home.packages = with pkgs; [eza];
    programs.direnv.enable = true;
    programs = {
        zsh = {
            enable = true;
            enableCompletion = true;
            plugins = [
            {
                name = "zsh-nix-shell";
                file = "nix-shell.plugin.zsh";
                src = pkgs.fetchFromGitHub {
                owner = "chisui";
                repo = "zsh-nix-shell";
                rev = "v0.8.0";
                sha256 = "1lzrn0n4fxfcgg65v0qhnj7wnybybqzs4adz7xsrkgmcsr0ii8b7";
                };
            }
            ];
            sessionVariables = variables;
            initContent = lib.mkOrder 1200 "
               if [ -z $IN_NIX_SHELL ]; then fastfetch; fi;
            ";
            oh-my-zsh = { # "ohMyZsh" without Home Manager
                enable = false;
                plugins = [ "git" "nix_shell" ];
                theme = "robbyrussell";
            };
            shellAliases = {
                nrs = "sudo nixos-rebuild switch --flake $HOME/nix_flake --impure";
                nrb = "sudo nixos-rebuild boot --flake $HOME/nix_flake --impure";
                ls = "eza --color=always --icons=always";
                tree = "eza --tree";
                gitree = "git log --oneline --graph --decorate --all";
            };
        };
        fzf = {
            enable = true;
            enableZshIntegration = true;
        };
        bash.sessionVariables = variables;
    };
}
