{ self, inputs, ... }:
{
  flake.nixosModules.VPSConfiguration =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    let
      selfpkgs = self.packages."${pkgs.system}";
    in
    {
      imports = [
        self.nixosModules.VPSHardware
        self.nixosModules.base
        self.nixosModules.secrets
        self.nixosModules.wg_host
        self.nixosModules.rustdesk
        self.nixosModules.traefik
      ];

      boot.loader.grub = {
        enable = true;
        device = "/dev/vda";
      };
      services.qemuGuest.enable = true;
      networking = {
        hostName = "vps";
        networkmanager.enable = true;
        firewall = {
          enable = true;
          allowPing = false;
          allowedTCPPorts = [ ];
          allowedUDPPorts = [ ];
        };
      };

      time.timeZone = "Europe/Berlin";

      i18n = {
        defaultLocale = "en_US.UTF-8";

        supportedLocales = [
          "en_US.UTF-8/UTF-8"
          "de_DE.UTF-8/UTF-8"
          "uk_UA.UTF-8/UTF-8"
        ];

        extraLocaleSettings = {
          LC_ADDRESS = "de_DE.UTF-8";
          LC_IDENTIFICATION = "de_DE.UTF-8";
          LC_MEASUREMENT = "de_DE.UTF-8";
          LC_MONETARY = "de_DE.UTF-8";
          LC_NAME = "de_DE.UTF-8";
          LC_NUMERIC = "de_DE.UTF-8";
          LC_PAPER = "de_DE.UTF-8";
          LC_TELEPHONE = "de_DE.UTF-8";
          LC_TIME = "de_DE.UTF-8";
        };
      };
      console.keyMap = "us";

      users.users.${config.preferences.user.name} = {
        isNormalUser = true;
        extraGroups = [
          "wheel"
          "networkmanager"
        ];
        openssh.authorizedKeys.keys = [
          "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGq6jwD3nHTh2RfmnjIt3oPibRAq/3sa0f1wuyp1bHZF"
        ];
      };
      services.openssh = {
        enable = true;
        ports = [ 22 ];
        openFirewall = true;
        settings = {
          PasswordAuthentication = false;
          KbdInteractiveAuthentication = false;
          PermitRootLogin = "no";
        };
      };

      preferences = {
        secrets = {
          publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICI1y6MNRGhrHJZsXGLT904PLK6PmgbnE41MpzMkZ+ol";
          storage = self + "/secrets/vps";
        };
        wg_host = {
          address = [ "10.10.10.1/24" ];
          peers = [
            {
              publicKey = "QVdX7Rdw7htgYNX5+aP9ItEll0zJfuHb2Sz7FtwzW38=";
              allowedIPs = [
                "10.10.10.2/32"
                "192.168.2.0/24"
              ];
            }
          ];
        };
        traefik = {
          domain = "archerymystery.dev";
          acmeEmail = "archerymystery@proton.me";
          sites = {
            vault = {
              url = "https://192.168.2.205:8000";
              insecureSkipVerify = true;
            };
            obsidian.url = "http://192.168.2.145:5984";
            immich.url = "http://192.168.2.190:2283";
          };
          tcp.minecraft = {
            port = 25565;
            backend = "192.168.2.54:25565";
          };
        };
        rustdesk.host = "rd.archerymystery.dev";
      };
      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];
      environment.systemPackages = [
        selfpkgs.environment_vps
      ];

      system.stateVersion = "26.11";
    };
}
