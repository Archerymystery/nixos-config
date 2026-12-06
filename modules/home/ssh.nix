{ ... }:
{
  flake.homeModules.ssh =
    { ... }:
    {
      programs.ssh = {
        enable = true;
        enableDefaultConfig = false;

        matchBlocks = {
          "*" = {
            addKeysToAgent = "yes";
            serverAliveInterval = 60;
            serverAliveCountMax = 3;
          };
        };
      };

      services.ssh-agent.enable = true;
    };
}
