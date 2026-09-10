{ config, pkgs, ... }:

{
  systemd.services.my-suspend-fix = {
    enable = true;
    description = "Fix suspend issue";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
       ExecStart="/bin/sh -c 'echo GPP0 > /proc/acpi/wakeup'";     
    };
  };
}
