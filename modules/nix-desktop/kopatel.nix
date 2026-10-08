{ ... }:

{
  users.users  = {
    "nixremote" = {
      isNormalUser = true;
      group = "nogroup";
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKh3cHleGxX1LbjDuy94YyQ+5raMcmPI4osLMj1qg5Oi root@Laptop-NixOS"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAXaRiFWJd2xDMCPrQGhp+1bayEe9iCOky7vsGf2K2iA root@nix-desktop"
      ];
    };
  };

  nix.distributedBuilds = true;
  nix.settings = {
    builders-use-substitutes = true;
    trusted-users = [ "nixremote" ];
  };
  nix.buildMachines = [
    {
      hostName = "Laptop-NixOS.local";
      sshUser = "nixremote";
      sshKey = "/root/.ssh/nixremote";
      protocol = "ssh-ng";
      system = "x86_64-linux";
      maxJobs = 4;
      publicHostKey = "c3NoLWVkMjU1MTkgQUFBQUMzTnphQzFsWkRJMU5URTVBQUFBSUtVaERBaUNrTVFsRVI4WDhTYU9GKzJ3MzA1OWR6cVluUHNRVHdkdVBlREMK";
      supportedFeatures = [ "nixos-test" "benchmark" "big-parallel" "kvm" ];
      mandatoryFeatures = [ ];
    }
    {
      hostName = "nix-desktop.local";
      sshUser = "nixremote";
      sshKey = "/root/.ssh/nixremote";
      protocol = "ssh-ng";
      system = "x86_64-linux";
      maxJobs = 4;
      publicHostKey = "c3NoLWVkMjU1MTkgQUFBQUMzTnphQzFsWkRJMU5URTVBQUFBSUZaZjNKNTFOQVpVV0JpeVhxaUE5UG1ZWGZvK2hHR2ZGbTFsTVh2U3JPRzYK";
      supportedFeatures = [ "nixos-test" "benchmark" "big-parallel" "kvm" ];
      mandatoryFeatures = [ ];
    }
  ];
}
