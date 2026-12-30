{...}: let 
  # builtins.fromJSON makes the code a real escape symbol
  esc = builtins.fromJSON ''"\u001b"'';
in{
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    config.global = {
      hide_env_diff = true;
      log_format = "${esc}[90m ‖ %s${esc}[90m";
    };
  };
}