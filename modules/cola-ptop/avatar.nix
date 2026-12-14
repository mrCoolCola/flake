{...}:{
  system.activationScripts.avatar.text = ''
    cp /home/mrcoolcola/nix_flake/home-manager/.face /home/mrcoolcola/.face
    chown mrcoolcola /home/mrcoolcola/.face
    cp /home/mrcoolcola/nix_flake/home-manager/.face /var/lib/AccountsService/icons/mrcoolcola
  '';
}