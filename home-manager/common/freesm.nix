{ inputs, pkgs, ... }: let 
  oreui = pkgs.fetchFromGitHub {
    owner = "ninsent";
    repo = "Ore-UI-theme-pack";
    rev = "0182e27d2d5e18b1ad46b282c3bb1f51b4183853";
    sha256 = "sha256-+t3a5JZDktqwiDOXh2U1BjT5rEJ+wbLFFjOMm2LRCOY=";
  };
  launcher = inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.freesmlauncher;
  # launcher = pkgs.prismlauncher;
in {
  home.file = {
    ".local/share/FreesmLauncher/icons/oreui".source = oreui + "/Ore UI - Instance Icons";
    ".local/share/FreesmLauncher/iconthemes/oreui".source = oreui + "/Ore UI - Icon Pack";
    ".local/share/FreesmLauncher/themes/oreui".source = oreui + "/Ore UI - Dark Diamond";
  };
  home.packages = [
    (launcher.override { jdks = [
      pkgs.temurin-jre-bin-8
      pkgs.temurin-jre-bin-17
      pkgs.temurin-jre-bin-21
      pkgs.temurin-jre-bin-27
    ];})
  ];
}