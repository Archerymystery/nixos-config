{
  lib,
  inputs,
  self,
  ...
}:
{
  perSystem =
    {
      pkgs,
      ...
    }:
    let
      selfpkgs = self.packages.${pkgs.system};
    in
    {
      packages.terminal =
        (inputs.wrappers.wrapperModules.kitty.apply {
          inherit pkgs;
          imports = [ self.wrappersModules.kitty ];
          shell = lib.getExe selfpkgs.environment;
        }).wrapper;
      packages.environment = inputs.wrappers.lib.wrapPackage {
        inherit pkgs;
        package = selfpkgs.fish;
        runtimeInputs = [
          pkgs.tree
          pkgs.bottom
          pkgs.yazi
          pkgs.nixfmt-tree
          pkgs.wl-clipboard
          pkgs.scrcpy
          pkgs.ffmpeg
          pkgs.android-tools
          pkgs.bat
          pkgs.devenv
          pkgs.fd
          pkgs.jq
          pkgs.ripgrep
          pkgs.tack

          selfpkgs.git
          selfpkgs.neovim

        ];
        env = {
          EDITOR = lib.getExe selfpkgs.neovim;
        };
      };
    };
}
