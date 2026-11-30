{ inputs, ... }: {
  nixpkgs.pkgs = import inputs.nixpkgs {
    system = "x86_64-linux";
    overlays = [ inputs.nix-cachyos-kernel.overlays.pinned ];
    config = {
      allowUnfree = true;
      nvidia.acceptLicense = true;
      permittedInsecurePackages = [
        "electron-36.9.5"
      ];
    };
  };
}