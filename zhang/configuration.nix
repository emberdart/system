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

  nix = {
    # max-jobs = 64;

    settings = {
      trusted-users = [ "root" "ember" ];

      system-features = [
        "kvm"
        "big-parallel"
        "gccarch-native" # todo
      ];

      substituters = [
        "https://cache.nixos.org"
        "https://nix-community.cachix.org"
        "https://nixcache.reflex-frp.org"
        "https://miso-haskell.cachix.org"
        "https://static-haskell-nix.cachix.org"
      ];

      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "winapps.cachix.org-1:HI82jWrXZsQRar/PChgIx1unmuEsiQMQq+zt05CD36g="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "ryantrinkle.com-1:JJiAKaRv9mWgpVAz8dwewnZe0AzzEAzPkagE9SP5NWI="
        "miso-haskell.cachix.org-1:6N2DooyFlZOHUfJtAx1Q09H0P5XXYzoxxQYiwn6W1e8="
        "hydra.iohk.io:f/Ea+s+dFdN+3Y/G+FDgSq+a5NEWhJGzdjvKNGv0/EQ="
        "static-haskell-nix.cachix.org-1:Q17HawmAwaM1/BfIxaEDKAxwTOyRVhPG5Ji9K3+FvUU="
      ];

      experimental-features = [
        "auto-allocate-uids"
        "ca-derivations"
        "cgroups"
        "flakes"
        "nix-command"
      ];

      auto-optimise-store = true;
    };

    gc = {
      automatic = true; # true
      options = "-d";
      dates = "weekly"; # "03:15"
      persistent = true; # like anacron
    };

    extraOptions = ''
      keep-outputs = false
      keep-derivations = false
    '';
    
    optimise = {
      automatic = true;
    };
  };

  system.stateVersion = "23.11";
}
