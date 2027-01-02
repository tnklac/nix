{ pkgs, ... }:
{
  programs.neovim.plugins = with pkgs.vimPlugins; [
    {
      plugin = gitsigns-nvim;
      type = "lua";
      config = ''
        require("gitsigns").setup({
          signs = {
            add          = { text = "▎" },
            change       = { text = "▎" },
            delete       = { text = "" },
            topdelete    = { text = "" },
            changedelete = { text = "▎" },
            untracked    = { text = "┆" },
          },
          current_line_blame = false,
          on_attach = function(bufnr)
            local gs = require("gitsigns")
            local map = function(mode, l, r, desc)
              vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
            end

            vim.keymap.set("n", "]c", function()
              if vim.wo.diff then return "]c" end
              vim.schedule(function() gs.nav_hunk("next") end)
              return "<Ignore>"
            end, { buffer = bufnr, expr = true, desc = "Next git hunk" })

            vim.keymap.set("n", "[c", function()
              if vim.wo.diff then return "[c" end
              vim.schedule(function() gs.nav_hunk("prev") end)
              return "<Ignore>"
            end, { buffer = bufnr, expr = true, desc = "Prev git hunk" })

            map("n", "<leader>gp", gs.preview_hunk, "Git preview hunk")
            map("n", "<leader>gr", gs.reset_hunk, "Git reset hunk")
            map("n", "<leader>gs", gs.stage_hunk, "Git stage hunk")
            map("n", "<leader>gb", gs.toggle_current_line_blame, "Git toggle line blame")
          end,
        })
      '';
    }
  ];
}
