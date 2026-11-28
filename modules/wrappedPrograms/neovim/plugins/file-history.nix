#TODO
{
  flake.neovimModules.file-history =
    { pkgs, lib, ... }:
    {
      vim = {
        extraPlugins.undotree.package = pkgs.vimPlugins.undotree;
        maps.normal."<leader>u" = {
          action = "<cmd>UndotreeToggle<cr>";
          desc = "Undo tree";
        };
      };
    };
}
