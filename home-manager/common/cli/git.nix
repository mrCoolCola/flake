{...}:{
  programs.git = {
    enable = true;
    settings.user = {
      name  = "mrCoolCola";
      email = "arseniyshtaub@gmail.com";
    };
    settings.init.defaultBranch = "main";
  };
}