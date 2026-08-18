{ inputs, lib, config, pkgs, ... }: {

  programs = {
    ssh = {
      startAgent = true;
      extraConfig = "
        Host *
            ControlMaster auto
            ControlPath /tmp/ssh_control_socket_%h_%p_%r
            ControlPersist 10m
            SetEnv TERM=xterm-256color

        Host host
            Port 5231
            User root
            ForwardAgent yes
            Match host host exec 'nc -w 1 -z 192.168.0.25 %p > /dev/null 2>&1'
                HostName 192.168.0.25 # Lan ip
            Match host host exec '! nc -w 1 -z 192.168.0.25 %p > /dev/null 2>&1 && nc -w 1 -z 192.168.1.2 %p > /dev/null 2>&1'
                HostName 192.168.1.2 # Dlink ip
            Match host host exec '! nc -w 1 -z 192.168.0.25 %p > /dev/null 2>&1 && ! nc -w 1 -z 192.168.1.2 %p > /dev/null 2>&1'
                HostName 205:cee4:b872:1881:adc1:b984:8402:a9f4 # Yggdrasil
        Host pentyh
            Port 22
            User lenovo
            ForwardAgent yes
            Match host pentyh exec 'nc -w 1 -z 192.168.0.23 %p > /dev/null 2>&1'
                HostName 192.168.0.23
            Match host pentyh exec 'nc -w 1 -z 192.168.99.99 %p > /dev/null 2>&1'
                HostName 10.144.99.99
        Host komp
            Port 5432
            User arseniy
            ForwardAgent yes
            ForwardX11 yes
            Match host komp exec 'nc -w 1 -z 192.168.0.26 %p > /dev/null 2>&1'
                HostName 192.168.0.26
            Match host komp exec '! nc -w 1 -z 192.168.0.26 %p > /dev/null 2>&1'
                HostName 200:d7eb:ec24:b443:5cb1:16ad:1411:338e
        Host veterok
            Port 22
            User aleksandr
            Match host veterok exec 'nc -w 1 -z 10.144.14.88 %p > /dev/null 2>&1'
                HostName 10.144.14.88
            Match host veterok exec '! nc -w 1 -z 10.144.14.88 %p > /dev/null 2>&1'
                HostName 200:eed9:f804:d35f:3ca3:a64c:c9dc:b80a
        Host anron
            HostName 10.144.57.221
            Port 22
            User anron
        Host rigmik
            User u0_a261
            Port 8022
            LocalForward 25565 localhost:25565
            LocalForward 8123 localhost:8123
            ForwardAgent yes
            LocalCommand 'sshfs rigmik /media/rigmik'
        Match host rigmik exec 'nc -w 1 -z 192.168.0.13 %p > /dev/null 2>&1'
            HostName 192.168.0.13
        Match host rigmik exec '! nc -w 1 -z 192.168.0.13 %p > /dev/null 2>&1'
            HostName 202:4729:a87d:9982:e574:7e9f:346d:f92c
        Host archvm
            User mrcoolcola
            HostName 192.168.122.25
            Port 22
            ForwardAgent yes
            ForwardX11 yes
        # git servers
        Host gh
            User git
            Hostname github.com
        Host cb
            AddressFamily inet
            User git
            Hostname codeberg.org
      ";
    };
  };
  services.gnome.gcr-ssh-agent.enable = false;

}
