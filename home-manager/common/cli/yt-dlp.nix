{ inputs, lib, config, pkgs, ... }: {
  home.packages = [
    pkgs.yt-dlp
  ];
  home.file.".config/yt-dlp.conf".text = ''
    --proxy "socks5://127.0.0.1:9050"
    --cookies-from-browser firefox
    --mark-watched
    -o "$XDG_DOWNLOAD_DIR/%(uploader)s - %(title)s.%(ext)s"
    --merge-output mkv
    --add-metadata
    --convert-thumbnails jpg
    --embed-thumbnail
    --embed-metadata
    --embed-subs
    --sub-langs en,en-orig,ru,ru-orig
    --embed-chapters
    --format "bv*[height=1080]+ba/b"
    --sponsorblock-mark selfpromo,sponsor
    --exec after_video:"dunstify 'YT-DLP' 'Done downloading video'"
  '';
}
