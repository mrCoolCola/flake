{ inputs, lib, config, pkgs, ... }:{
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    settings.publish = {
      disable-publishing = false;
      publish-addresses = true;
      # domain = true;
      # hinfo = true;
      disable-user-service-publishing = false;
      # workstation = true;
    };
  };
}
