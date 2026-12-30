{inputs, ...}:{
  nixpkgs.overlays = [ inputs.nix-cachyos-kernel.overlays.default ];
  nixpkgs.config = {
    allowUnfree = true;
    nvidia.acceptLicense = true;
    permittedInsecurePackages = [
      "electron-36.9.5"
    ];
  };
}