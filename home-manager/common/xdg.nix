{inputs, lib, config, ...}: {
  xdg.userDirs = { 
    enable = true;
    createDirectories = true;
    setSessionVariables = true;
  };
}