{ self, inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      packages.myNoctalia = inputs.wrapper-modules.wrappers.noctalia.wrap {
        inherit pkgs;
        #todo rewrite into nix
        settings = builtins.fromTOML (builtins.readFile ./noctalia-config.toml);
      };
    };
}
