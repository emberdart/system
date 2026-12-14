let myKeys = [
  "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAO09huN3wiCQuQHknlELL+lv9p9Bt3KMG4m4n+gHDjh dwd@glados"
  "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKEYM0/NBo6pFp+KuHqA5xLy/FHYInlbeL5Rz4SBAYEy root@scorpii"
  "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILuyshOXnRBj0hoTuCjQDTt3eD7mpD0ZhWTmvLE3OO6i ember@algorab"
  "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILHStdkxm+8oylI4Y3fzqKsbTHVSKB0aep2wSSddOt1L root@algorab"
];
in
{ pkgs, ... }: {
  imports = [
    ./hardware-configuration.nix
  ];

  boot.tmp.cleanOnBoot = true;
  zramSwap.enable = true;
  networking.hostName = "zhang";
  networking.domain = "jolharg.com";
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 22 80 443 ];
    checkReversePath = "strict";
    logRefusedConnections = true;
    logRefusedPackets = true;
  };
  services.openssh = {
    enable = true;
    ports = [ 22 ];
    settings = {
      PermitTunnel = true;
    };
  };
  services.nginx = let helloWorld = pkgs.writeTextDir "index.html" ''
      <!doctype html>
      <html>
      <h1>Hello World!</h1>
      </html>
    '';
  in {
    enable = true;
    recommendedProxySettings = true;
    serverNamesHashBucketSize = 128;
    virtualHosts = {
      "zhang.jolharg.com" = {
        default = true;
        forceSSL = true;
        enableACME = true;
        root = helloWorld.outPath;
      };
      "apmqgcbrphqyth4lxdoavizu3pjbcqjuu67o2gtx6epvgvyw7cppyzad.onion" = {
        root = helloWorld.outPath;
        forceSSL = false;
        enableACME = false;
      };
    };
  };

  services.tor = {
    enable = true;
    enableGeoIP = false;
    # backup /var/lib/tor/onion/myOnion
    relay = {
      onionServices = {
        myOnion = {
          version = 3;
          map = [{
            port = 80;
            target = {
              addr = "[::1]";
              port = 80;
            };
          }];
        };
      };
    };
  };

  environment.systemPackages = with pkgs; [
    vim
    screen
    iodine
    python3
    tcpdump
    nmap
  ];

  users = {
    users = {
      root = {
        openssh.authorizedKeys.keys = myKeys;
      };
      ember = {
        createHome = true;
        # name = "Ember Dart";
        description = "Ember Dart";
        # initialHashedPassword = builtins.readFile "${privateDir}/users/${username}/hashed_password";
        isNormalUser = true;
        extraGroups = [
          "wheel"
        ];
        openssh.authorizedKeys.keys = myKeys;
        linger = true;
        homeMode = "755";
      };
    };
  };
  security.acme.acceptTerms = true;
  system.stateVersion = "23.11";
}
