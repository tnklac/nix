{pkgs, ...}:
{
  programs.neovim = {
    plugins = with pkgs.vimPlugins; [
      {
        plugin = nvim-lspconfig;
        type = "lua";
        config = ''
	        vim.lsp.config('postgres_lsp', {
            root_markers = { ".git", "postgres-language-server.jsonc", ".env" },
            workspace_required = false,
            settings = {
              postgres = {
                connectionString = os.getenv("DATABASE_URL") or "",
              },
            },
          })

          vim.lsp.config('nil_ls', {
            settings = {
              ['nil'] = {
                nix = {
                  flake = {
                    autoArchive = false,
                  },
                },
              },
            },
          })



          vim.lsp.enable({
            "lua_ls",
            "pyright",
            "clangd",
            "nil_ls",
            "postgres_lsp",
            "gopls",
          })
        '';
      }
    ];

  initLua = ''
      vim.diagnostic.config({
      virtual_text = {
        prefix = '●',
        spacing = 4,
        source = "if_many",
      },
      signs = true,
      underline = true,
      update_in_insert = false,
      severity_sort = true,
      })
  '';

  };


}
