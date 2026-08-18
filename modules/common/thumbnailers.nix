{ lib, pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    webp-pixbuf-loader
    ffmpeg-headless
    gst-thumbnailers
    icoextract # provides exe thumbnailer
    gdk-pixbuf
  ];
}