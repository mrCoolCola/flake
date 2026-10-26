{...}: {
  xdg.configFile.fastfetch.source = builtins.fetchGit {
    url = "https://github.com/mrCoolCola/fastfetch.git";
    ref = "main";
  }; 
}