{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    webp-pixbuf-loader
    ffmpeg-headless
    gst-thumbnailers
    icoextract # provides exe thumbnailer
    gdk-pixbuf # PNG, JPEG, GIF, BMP, ICO, etc.
    poppler # pdf 
    freetype # fonts preview
    libheif.bin
    libheif.out # heif/avif
    libjxl
  ];
}