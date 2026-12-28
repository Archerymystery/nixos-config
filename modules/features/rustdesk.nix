{ ... }:
{
  flake.nixosModules.rustdesk =
    { config, lib, ... }:
    let
      cfg = config.preferences.rustdesk;
    in
    {
      options.preferences.rustdesk.host = lib.mkOption {
        type = lib.types.str;
        description = "Public IP or domain of the relay server.";
      };

      config.services.rustdesk-server = {
        enable = true;
        openFirewall = true;
        signal.relayHosts = [ cfg.host ];
      };
    };
}
