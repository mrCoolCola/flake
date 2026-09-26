{pkgs, ...}:{
  environment.systemPackages = with pkgs; [google-chrome];
  programs.chromium = {
    enable = true;
    enablePlasmaBrowserIntegration = true;
    extensions = [
      "mnjggcdmjocbbbhaepdhchncahnbgone" # sponsorblock
      "omkfmpieigblcllmkgbflkikinpkodlk" # enhanced-h264ify
    ];
  };
}