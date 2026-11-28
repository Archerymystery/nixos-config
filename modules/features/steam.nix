{ self, inputs, ... }:
{
  flake.nixosModules.steam =
    { pkgs, ... }:

    {
      environment.systemPackages = with pkgs; [
        steam-run
        protonup-qt
      ];

      programs.steam = {
        enable = true;
        remotePlay.openFirewall = true;
        dedicatedServer.openFirewall = true;
        localNetworkGameTransfers.openFirewall = true;
      };
    };
}
