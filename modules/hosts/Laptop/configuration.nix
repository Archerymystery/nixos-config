{ self, inputs, ... }:
{
  flake.nixosModules.LaptopConfiguration =
    {
      pkgs,
      config,
      ...
    }:
    let
      selfpkgs = self.packages.${pkgs.system};
    in

    {
      imports = [
        self.nixosModules.LaptopHardware
        self.nixosModules.desktop
        self.nixosModules.general
        self.nixosModules.base
        self.nixosModules.sddm
        self.nixosModules.docker
        self.nixosModules.nix-ld
        self.nixosModules.security
        self.nixosModules.secrets
      ];
      preferences.secrets = {
        publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIER/bxny7cRKq4f1gf+CrGnAvXZd8F9v0nwFLlNCwf76";
        storage = self + "/secrets/Laptop";
        githubToken.enable = true;
      };
      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];
      networking = {
        hostName = "ArcherLaptop";
        networkmanager.enable = true;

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
      services = {
        upower.enable = true;
        pipewire = {
          enable = true;
          alsa.enable = true;
          alsa.support32Bit = true;
          pulse.enable = true;
        };
        xserver.xkb = {
          layout = "us";
          variant = "";
        };
        xserver = {
          enable = false;
          videoDrivers = [ "nvidia" ];
        };

      };
      nixpkgs.config.allowUnfree = true;
      console.keyMap = "us";

      hardware = {
        bluetooth = {
          enable = true;
          powerOnBoot = true;
        };
        nvidia = {
          modesetting.enable = true;
          open = true;
          powerManagement.enable = false;
          nvidiaSettings = true;
          package = config.boot.kernelPackages.nvidiaPackages.stable;
        };
      };
      programs.fish = {
        enable = true;
        package = selfpkgs.fish;
      };
      environment.systemPackages = with pkgs; [
        vim
        firefox
        wget
      ];
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        users.${config.preferences.user.name} = self.homeModules.LaptopHome;
      };
      system.stateVersion = "25.11";
    };
}
