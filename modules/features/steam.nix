{ self, inputs, ... }:
{
  flake.nixosModules.steam =
    { pkgs, ... }:

    {
      hardware.graphics = {
        enable = true;
        enable32Bit = true;
      };

      environment.systemPackages = with pkgs; [
        steam-run
        protonup-qt
        mangohud
      ];

      programs.steam = {
        enable = true;
        remotePlay.openFirewall = true;
        dedicatedServer.openFirewall = true;
        localNetworkGameTransfers.openFirewall = true;

        extraCompatPackages = with pkgs; [
          proton-ge-bin
        ];

        gamescopeSession.enable = true;
      };

      programs.gamemode.enable = true;
    };
}
