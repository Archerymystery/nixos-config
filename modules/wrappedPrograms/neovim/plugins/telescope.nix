{
  flake.neovimModules.telescope =
    { ... }:
    {
      vim = {
        telescope = {
          enable = true;
          extensions = [
            {
              name = "frecency";
              setup = {
                show_scores = true;
                show_unindexed = true;
                ignore_patterns = [
                  "*.git/*"
                  "*/tmp/*"
                ];
              };
            }
          ];
        };
      };
    };
}
