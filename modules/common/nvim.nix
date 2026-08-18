{ inputs, lib, config, pkgs, ... }: {
programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;
    configure = {
        customRC = ''
            set number
            set cc=80
            set list
            set listchars=tab:→\ ,space:·,nbsp:␣,trail:•,eol:¶,precedes:«,extends:»
        '';
        packages.myVimPackage = with pkgs.vimPlugins; {
            start = [ ctrlp-vim ];
        };
    };
};
}