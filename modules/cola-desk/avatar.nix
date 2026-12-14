{...}:{
  system.activationScripts.avatar.text = ''
    cp /home/arseniy/nix_flake/home-manager/.face /home/arseniy/.face
    chown arseniy /home/arseniy/.face
    cp /home/arseniy/nix_flake/home-manager/.face /var/lib/AccountsService/icons/arseniy
  '';
}