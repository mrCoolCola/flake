{pkgs, ...}: {
  environment.systemPackages = [ pkgs.sddm-astronaut ];
  services.displayManager.sddm = {
    enable = true;
    package = pkgs.kdePackages.sddm;
    extraPackages = with pkgs; [
      kdePackages.qtmultimedia # Required for video backgrounds/audio
    ];
    theme = "sddm-astronaut-theme";
  };
  system.activationScripts = {
    print_sddm.text = builtins.trace "configuring sddm..." "";
  };
}