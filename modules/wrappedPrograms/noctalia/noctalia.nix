{ inputs, ... }:
{
  perSystem =
    { pkgs, lib, ... }:
    let
      rawNoctalia = inputs.wrapper-modules.wrappers.noctalia.wrap {
        inherit pkgs;
        settings = (import ./_noctalia-settings.nix { inherit pkgs; }).settings;
      };
    in
    {
      packages.myNoctalia = pkgs.symlinkJoin {
        name = "myNoctalia";
        paths = [ rawNoctalia ];
        nativeBuildInputs = [ pkgs.makeWrapper ];
        postBuild = ''
          for bin in "$out/bin/"*; do
            if [ -x "$bin" ] && [ ! -d "$bin" ]; then
              wrapProgram "$bin" \
               --run 'if [ -r /run/nix-secrets/secrets/github_token ]; then export GITHUB_TOKEN="$(cat /run/nix-secrets/secrets/github_token)"; fi' \
               --prefix PATH : "${
                 lib.makeBinPath [
                   pkgs.tack
                   pkgs.qrencode
                   pkgs.zenity
                 ]
               }"
            fi
          done
        '';
        meta.mainProgram = "noctalia";
      };
    };
}
