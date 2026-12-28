{ ... }:
{
  flake.nixosModules.traefik =
    { config, lib, ... }:
    let
      cfg = config.preferences.traefik;
    in
    {
      options.preferences.traefik = {
        domain = lib.mkOption {
          type = lib.types.str;
          description = "Base domain.";
        };
        acmeEmail = lib.mkOption {
          type = lib.types.str;
          description = "Email for Let's Encrypt.";
        };
        sites = lib.mkOption {
          default = { };
          description = "Sites to proxy, keyed by subdomain.";
          type = lib.types.attrsOf (
            lib.types.submodule {
              options = {
                url = lib.mkOption {
                  type = lib.types.str;
                  description = "Backend URL.";
                };
                insecureSkipVerify = lib.mkOption {
                  type = lib.types.bool;
                  default = false;
                  description = "Accept a self-signed backend certificate.";
                };
              };
            }
          );
        };
        tcp = lib.mkOption {
          default = { };
          description = "Raw TCP services to forward.";
          type = lib.types.attrsOf (
            lib.types.submodule {
              options = {
                port = lib.mkOption {
                  type = lib.types.port;
                  description = "Public port.";
                };
                backend = lib.mkOption {
                  type = lib.types.str;
                  description = "host:port of the backend.";
                };
              };
            }
          );
        };
      };

      config = {
        networking.firewall.allowedTCPPorts = [
          80
          443
        ]
        ++ lib.mapAttrsToList (_: s: s.port) cfg.tcp;

        services.traefik = {
          enable = true;
          staticConfigOptions = {
            entryPoints = {
              web = {
                address = ":80";
                http.redirections.entryPoint = {
                  to = "websecure";
                  scheme = "https";
                };
              };
              websecure.address = ":443";
            }
            // lib.mapAttrs (_: s: { address = ":${toString s.port}"; }) cfg.tcp;

            certificatesResolvers.le.acme = {
              email = cfg.acmeEmail;
              storage = "${config.services.traefik.dataDir}/acme.json";
              httpChallenge.entryPoint = "web";
            };
          };

          dynamicConfigOptions = {
            http = {
              routers = lib.mapAttrs (name: _: {
                rule = "Host(`${name}.${cfg.domain}`)";
                entryPoints = [ "websecure" ];
                service = name;
                tls.certResolver = "le";
              }) cfg.sites;

              services = lib.mapAttrs (_: site: {
                loadBalancer = {
                  servers = [ { inherit (site) url; } ];
                }
                // lib.optionalAttrs site.insecureSkipVerify {
                  serversTransport = "selfsigned";
                };
              }) cfg.sites;

              serversTransports.selfsigned.insecureSkipVerify = true;
            };
          }
          // lib.optionalAttrs (cfg.tcp != { }) {
            tcp = {
              routers = lib.mapAttrs (name: _: {
                rule = "HostSNI(`*`)";
                entryPoints = [ name ];
                service = name;
              }) cfg.tcp;
              services = lib.mapAttrs (_: s: {
                loadBalancer.servers = [ { address = s.backend; } ];
              }) cfg.tcp;
            };
          };
        };
      };
    };
}
