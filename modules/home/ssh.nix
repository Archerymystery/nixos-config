{ ... }:
{
  flake.homeModules.ssh =
    { config, ... }:
    {
      programs.ssh = {
        enable = true;
        enableDefaultConfig = false;

        includes = [ "${config.home.homeDirectory}/.ssh/config.local" ];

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
