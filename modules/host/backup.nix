{...}:{
  services.borgbackup.repos.test.path = "/mnt/ext_hdd/repo";
  services.borgbackup.jobs."borgbase" = {
    paths = [
      "/mnt/ext_hdd/photos"
      "/mnt/ext_hdd/music"
    ];
    repo = "test";
    # encryption = {
    #   mode = "repokey-blake2";
    #   passCommand = "cat /root/borgbackup/passphrase";
    # };
    # environment.BORG_RSH = "ssh -i /root/borgbackup/ssh_key";
    compression = "auto,lzma";
    startAt = "weekly";
  };
}