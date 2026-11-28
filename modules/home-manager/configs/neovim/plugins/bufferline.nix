{pkgs, ...}:
{
    programs.neovim.plugins = with pkgs.vimPlugins; [
      {
        plugin = bufferline-nvim;
        type = "lua";

        config = ''
        vim.opt.termguicolors = true
        local bufferline = require("bufferline")

        bufferline.setup{
        options = {
        mode = "buffers",
        numbers = "ordinal",
        diagnostics = "nvim_lsp",
        seperator_style = "slant",

        custom_filter = function(buf_number)
          local buftype = vim.bo[buf_number].buftype
          local filetype = vim.bo[buf_number].filetype
          if buftype == "terminal" or filetype == "toggleterm" then
            return false
          end
            return true
        end,
        left_mouse_command = function(bufnr)
          local current_buftype = vim.bo.buftype
          local current_filetype = vim.bo.filetype

          if current_buftype == "terminal" or current_filetype == "toggleterm" then
            return
          end

          vim.cmd(string.format("buffer %d", bufnr))
        end,


        offsets = {
          {
            filetype = "neo-tree",  
            text = " File Explorer", 
            text_align = "left",    
            separator = true,       
          }
        },

        vim.keymap.set('n', '<S-l>', '<Cmd>BufferLineCycleNext<CR>', { desc = 'Next Buffer' }),
        vim.keymap.set('n', '<S-h>', '<Cmd>BufferLineCyclePrev<CR>', { desc = 'Prev Buffer' })
      }
    }
        '';

      }
    ];


}
