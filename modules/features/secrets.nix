{ self, inputs, ... }:
{
  flake.nixosModules.secrets =
    { config, lib, ... }:
    let
      cfg = config.preferences.secrets;
      tokenPath = config.security.nix-secrets.secrets.github_token.path;
    in
    {
      imports = [ inputs.nix-secrets.nixosModules.default ];

      options.preferences.secrets = {
        publicKey = lib.mkOption {
          type = lib.types.str;
          description = "Public key used to encrypt secrets (age1... or ssh-ed25519 ...).";
        };
        identityPath = lib.mkOption {
          type = lib.types.str;
          default = "/var/lib/nix-secrets/id_ed25519";
          description = "Path to the private key used to decrypt secrets.";
        };
        storage = lib.mkOption {
          type = lib.types.path;
          default = self + "/secrets";
          description = "Directory containing the encrypted secrets.";
        };
        githubToken.enable = lib.mkEnableOption "the GitHub token secret";
      };

      config = lib.mkMerge [
        {
          security.nix-secrets = {
            enable = true;
            storage = cfg.storage;
            identityPaths = [ cfg.identityPath ];
            recipientAliases.me = cfg.publicKey;
          };
        }
        (lib.mkIf cfg.githubToken.enable {
          security.nix-secrets.secrets.github_token = {
            recipients = [ "me" ];
            owner = config.preferences.user.name;
          };
          programs.fish.interactiveShellInit = ''
            test -r ${tokenPath}; and set -gx GITHUB_TOKEN (cat ${tokenPath})
          '';
        })
      ];
    };
}
