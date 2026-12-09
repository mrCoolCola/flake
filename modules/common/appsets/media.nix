{pkgs, ...}:{
  environment.systemPackages = with pkgs; [
    kdePackages.kdenlive
    gimp
    picard
  ];
}