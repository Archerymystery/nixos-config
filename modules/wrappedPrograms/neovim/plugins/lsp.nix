{
  flake.neovimModules.lsp =
    { lib, ... }:
    {
      vim = {
        luaConfigRC.csharp-format = lib.nvim.dag.entryAnywhere ''
          vim.api.nvim_create_autocmd("BufWritePre", {
            pattern = "*.cs",
            callback = function(args)
              vim.lsp.buf.format({ bufnr = args.buf, async = false })
            end,
          })
        '';
        lsp = {
          enable = true;
          formatOnSave = true;
          lightbulb.enable = true;
          #   servers.clangd = {
          #     cmd = lib.mkForce [
          #       "clangd"
          #       "--header-insertion=never"
          #       "--background-index"
          #     ];
          #     initOptions = {
          #       fallbackFlags = [ "-std=c++23" ];
          #     };
          #   };
          servers = {
            nixd = {
              settings = {
                nixd = {
                  nixpkgs = {
                    expr = "import <nixpkgs> { }";
                  };
                  formatting = {
                    command = [ "nixfmt" ];
                  };
                };
              };
            };
            csharp_ls.cmd = lib.mkForce [
              "csharp-ls"
              "--features"
              "razor-support"
              "--features"
              "metadata-uris"
            ];
          };
        };

        autocmds = [
          {
            event = [ "BufWritePre" ];
            pattern = [
              "*.c"
              "*.h"
              "*.cpp"
            ];
            command = "lua vim.lsp.buf.format()";
          }
        ];
        languages = {
          enableTreesitter = true;
          enableExtraDiagnostics = true;

          clang = {
            enable = true;
            lsp.enable = true;
            lsp.servers = [ "clangd" ];

          };

          rust = {
            enable = true;
            extensions.crates-nvim.enable = true;
            format = {
              enable = true;
              type = [ "rustfmt" ];
            };
            lsp = {
              enable = true;
            };
          };

          python = {
            enable = true;
            format = {
              enable = true;
              type = [ "black" ];
            };
            lsp.enable = true;
            lsp.servers = [ "pyright" ];
          };

          nix = {
            enable = true;
            format = {
              enable = true;
              type = [ "nixfmt" ];
            };
            lsp = {
              enable = true;
              servers = [ "nixd" ];
            };
          };
          bash = {
            enable = true;
            lsp = {
              enable = true;
              servers = [ "bash-language-server" ];
            };
            format = {
              enable = true;
              type = [ "shfmt" ];
            };
          };

          cmake = {
            enable = true;
            lsp = {
              enable = true;
              servers = [ "neocmakelsp" ];
            };
          };

          make = {
            enable = true;
          };

          csharp = {
            enable = true;
            lsp = {
              enable = true;
              servers = [ "csharp_ls" ];
            };
            format = {
              enable = false;
              # type = [ "csharpier" ];
            };
          };
        };
      };
    };
}
