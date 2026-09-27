{pkgs, ...}:{
  environment.systemPackages = [
    (pkgs.google-chrome.override {
      commandLineArgs = [
        "--enable-features=VaapiVideoDecoder,VaapiIgnoreDriverChecks"
        "--ignore-gpu-blocklist"
        "--enable-zero-copy"
        # "--use-gl=desktop"  # убери, если используешь Wayland
      ];
    })
  ];
  programs.chromium = {
    enable = true;
    enablePlasmaBrowserIntegration = true;
    extensions = [
      "mnjggcdmjocbbbhaepdhchncahnbgone" # sponsorblock
      "omkfmpieigblcllmkgbflkikinpkodlk" # enhanced-h264ify
    ];
  };
}