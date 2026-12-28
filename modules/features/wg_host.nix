{ ... }:
{
  flake.nixosModules.wg_host =
    { config, lib, ... }:
    let
      cfg = config.preferences.wg_host;
    in
    {
      options.preferences.wg_host = {
        address = lib.mkOption { type = lib.types.listOf lib.types.str; };
        port = lib.mkOption {
          type = lib.types.port;
          default = 51820;
        };
        peers = lib.mkOption {
          type = lib.types.listOf lib.types.attrs;
          default = [ ];
        };
      };

      config = {
        security.nix-secrets.secrets.wg_private_key.recipients = [ "me" ];
        networking.wg-quick.interfaces.wg0 = {
          inherit (cfg) address peers;
          listenPort = cfg.port;
          privateKeyFile = config.security.nix-secrets.secrets.wg_private_key.path;
        };
        networking.firewall.allowedUDPPorts = [ cfg.port ];
        boot.kernel.sysctl."net.ipv4.ip_forward" = 1;
      };
    };
}
