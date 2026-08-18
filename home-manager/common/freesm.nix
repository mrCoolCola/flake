{ inputs, lib, config, pkgs, freesmlauncher, ... }: {
  home.packages = [
    inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.freesmlauncher
  ];
}