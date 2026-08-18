{ config, pkgs, ... }:

{
  # 2. udev-правило, которое добавляет тег systemd к нашему устройству
  services.udev.extraRules = ''
    KERNEL=="video2", SUBSYSTEM=="video4linux", TAG+="systemd", ENV{SYSTEMD_WANTS}+="virtual-cam.service"
  '';

  # 3. Systemd-сервис, который будет запущен при активации устройства udev
  systemd.services."virtual-cam" = {
    description = "Forward video from /dev/video0 to virtual camera /dev/video2";
    # Сервис запускается только когда systemd видит, что устройство нужно
    bindsTo = [ "sys-devices-virtual-video4linux-video2.device" ];
    after = [ "sys-devices-virtual-video4linux-video2.device" ];
    wantedBy = [ "multi-user.target" ];

    serviceConfig = {
      Type = "simple";
      User = "arseniy";
      ExecStart = ''
        ${pkgs.ffmpeg}/bin/ffmpeg \
          -input_format mjpeg \
          -framerate 30 \
          -video_size 1920x1080 \
          -i /dev/video0 \
          -vcodec copy \
          -f v4l2 \
          /dev/video2
      '';
      # Автоматический останов через 5 секунд после того, как сервис перестал быть нужен
      StopWhenUnneeded = true;
      Restart = "on-failure";
    };
  };
}