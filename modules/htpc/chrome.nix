{pkgs, ...}:{
  # environment.systemPackages = with pkgs; [google-chrome];
  programs.chromium = {
    enable = true;
    enablePlasmaBrowserIntegration = true;
    package = pkgs.chromium.override {
      commandLineArgs = [
        "--enable-features=VaapiVideoDecoder,VaapiIgnoreDriverChecks"
        "--ignore-gpu-blocklist"
        "--enable-zero-copy"
        "--use-gl=desktop"
      ];
    };
    extensions = [
      "mnjggcdmjocbbbhaepdhchncahnbgone" # sponsorblock
      "omkfmpieigblcllmkgbflkikinpkodlk" # enhanced-h264ify
    ];
  };
}