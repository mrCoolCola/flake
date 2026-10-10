{lib, ...}: {
  networking.nameservers = lib.mkForce [ "127.0.0.1" ];
  services = {
    # I'm not actually using the dnsmasq service. Pi-hole provides
    # it's own dnsmasq. I'm using Nix' ability to manage the
    # dnsmasq-style configuration file that Pi-hole utilizes.
    dnsmasq = {
      enable = false;
      settings = {
        interface = "lo";
        # address = [
        # ];
        dhcp-name-match = [
          "set:hostname-ignore,wpad"
          "set:hostname-ignore,localhost"
        ];
        # Set DHCP option 6 to the DNS server you nodes should use.
        dhcp-option = [
          "vendor:MSFT,2,1i"
          "6,127.0.0.1"
        ];
      };
    };
    pihole-ftl = {
      enable = true;
      lists = [
        {
          url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";
          type = "block";
          enabled = true;
          description = "Steven Black's HOSTS";
        }
        {
          url = "https://raw.githubusercontent.com/hagezi/dns-blocklists/main/adblock/popupads.txt";
          type = "block";
          enabled = true;
          description = "popup ads list";
        }
        {
          url = "https://raw.githubusercontent.com/hagezi/dns-blocklists/main/adblock/ultimate.txt";
          type = "block";
          enabled = true;
          description = "adblok";
        }
        {
          url = "https://cdn.jsdelivr.net/gh/hagezi/dns-blocklists@latest/adblock/ultimate.txt";
          type = "block";
          enabled = true;
          description = "ultimate adblock";
        }
      ];
      queryLogDeleter.enable = true;
      settings = {
        # misc.readOnly = false;
        dns = {
          expandHosts = true;
          interface = "lo";
          port = 53;
          hosts = [
            "192.168.0.25   host4"
            "10.144.16.16  hostz"
          ];
          upstreams = ["65.87.7.164" "9.9.9.9"];
          rateLimit = {
            count = 9999;
            interval = 1;
            # no more than 9999 requests in 1 sec
          };
        };
        # Let's not use Pi-hole time service.
        ntp = {
          ipv4.active = false;
          ipv6.active = false;
          sync.active = false;
        };
        webserver = {
          api = {
            # To manage the web login:
            # 1) Temporarily set misc.readOnly to false in
            #    configuration.nix and switch to it.
            # 2) Manually set a password:
            #    Pi-hole web console > Settings > All settings >
            #    Webserver and API > webserver.api.password > Value: ******
            # 3) Read the generated hash:
            #    sudo pihole-FTL --config webserver.api.pwhash
            # pwhash = "$BALLOON-SHA256...";
          };
          session = {
            timeout = 43200; # 12h
          };
        };
      };
      useDnsmasqConfig = true;
    };

    pihole-web = {
      enable = true;
      ports = [80];
    };

    resolved = {
      # extraConfig = ''
      #   DNSStubListener=no
      #   MulticastDNS=off
      # '';
    };
  };

  #
  # System
  #
  system.activationScripts = {
    print-pi-hole = {
      text = builtins.trace "building the pi-hole configuration..." "";
    };
  };

  #
  # Systemd
  #
  # The following silences a benign FTL.log warning:
  # WARNING API: Failed to read /etc/pihole/versions (key: internal_error)
  systemd.tmpfiles.rules = [
    # Type Path Mode User Group Age Argument
    "f /etc/pihole/versions 0644 pihole pihole - -"
  ];
}
