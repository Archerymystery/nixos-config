{ self, inputs, ... }:
let
  base = {
    add_newline = true;
    command_timeout = 1300;
    scan_timeout = 50;
    format = "$username $directory $python$nix_shell$nodejs$lua$golang$rust$php$git_branch$git_commit$git_state$git_status$cmd_duration \n$os$character ";
    character = {
      success_symbol = "[❯](bold green)";
      error_symbol = "[❯](bold red)";
      format = "$symbol";
    };
    username = {
      style_user = "#fc6203 bold";
      style_root = "black bold";
      format = "[$user]($style)";
      disabled = false;
      show_always = true;
    };
    os = {
      disabled = false;
      style = "bold #61afef";
      symbols = {
        NixOS = "󱄅 ";
      };
    };
    battery = {
      format = "[$symbol$percentage]($style) ";
      charging_symbol = " ";
      discharging_symbol = " ";
      empty_symbol = " ";
      full_symbol = " ";
      unknown_symbol = " ";
      disabled = false;
      display = [
        {
          style = "red bold";
          threshold = 10;
        }
      ];
    };
    python = {
      format = "[$symbol$pyenv_prefix($version )(($virtualenv) )]($style)";
      python_binary = [
        "python"
        "python3"
        "python2"
      ];
      pyenv_prefix = "pyenv ";
      pyenv_version_name = true;
      style = "yellow bold";
      symbol = " ";
      version_format = "v$raw";
      disabled = false;
      detect_extensions = [ "py" ];
      detect_folders = [ ];
    };
    nodejs = {
      format = "[$symbol($version )]($style)";
      not_capable_style = "bold red";
      style = "bold green bg:0x86BBD8";
      symbol = " ";
      version_format = "v$raw";
      disabled = false;
      detect_extensions = [
        "js"
        "mjs"
        "cjs"
        "ts"
        "mts"
        "cts"
      ];
      detect_files = [
        "package.json"
        ".node-version"
        ".nvmrc"
      ];
      detect_folders = [ "node_modules" ];
    };
  };
in
{
  perSystem =
    { pkgs, ... }:
    {
      packages.starship =
        (inputs.wrappers.wrapperModules.starship.apply {
          inherit pkgs;
          imports = [ self.wrappersModules.starship ];
        }).wrapper;
      packages.starship_vps =
        (inputs.wrappers.wrapperModules.starship.apply {
          inherit pkgs;
          imports = [ self.wrappersModules.starship_vps ];
        }).wrapper;
    };

  flake.wrappersModules.starship =
    { ... }:
    {
      config.settings = base;
    };

  flake.wrappersModules.starship_vps =
    { ... }:
    {
      config.settings = base // {
        format = "[ VPS ](bold white bg:red) $username$hostname $directory $nix_shell$git_branch$git_commit$git_state$git_status$cmd_duration $memory_usage\${custom.disk}\${custom.failed}\n$os$character ";
        hostname = {
          ssh_only = false;
          format = "[@$hostname](bold red)";
        };
        memory_usage = {
          disabled = false;
          threshold = 0;
          format = "[RAM $ram_pct](bold yellow) ";
        };
        custom = {
          disk = {
            command = "df --output=pcent / | tail -n 1 | tr -d ' '";
            when = true;
            shell = [ "sh" ];
            format = "[DISK $output](bold blue) ";
          };
          failed = {
            command = "systemctl --failed --no-legend --plain | wc -l";
            when = ''test -n "$(systemctl --failed --no-legend --plain)"'';
            shell = [ "sh" ];
            format = "[FAILED $output](bold red) ";
          };
        };
      };
    };
}
