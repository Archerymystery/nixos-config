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
                --set TACK_NIX_CONF_TOKENS 1 \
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
