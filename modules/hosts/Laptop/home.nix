{ self, pkgs, ... }:
{

  flake.homeModules.LaptopHome =
    { pkgs, ... }:
    {
      imports = [
        self.homeModules.vesktop
        self.homeModules.ssh
      ];
      home.packages = [ pkgs.home-manager ];
      home.stateVersion = "25.05";
      programs.ssh.matchBlocks = {
        "github.com" = {
          hostname = "github.com";
          user = "git";
          identityFile = "~/.ssh/id_ed25519_github";
          identitiesOnly = true;
        };
      };
    };
}
