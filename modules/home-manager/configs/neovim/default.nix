{ pkgs, ... }:

{
  imports = [
  ./plugins/bufferline.nix
  ./plugins/catppuccin.nix
  ./plugins/lualine.nix
  ./plugins/neotree.nix
  ./plugins/telescope.nix
  ./plugins/lsp.nix
  ./plugins/cmp.nix
  ./plugins/dashboard.nix
  ./plugins/treesitter.nix
  ./plugins/render-markdown.nix
  ./plugins/ipynb.nix
  ./plugins/gitsigns.nix
  ];



  
  programs.neovim = {
    enable = true;
    withRuby = false;
    withPython3 = false;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    # 1. Dependencies
    extraPackages = with pkgs; [
      # -- System Tools --
      ripgrep      
      fd           
      gcc          
      unzip        
      wl-clipboard 

      # -- LSP Servers & Formatters 
      lua-language-server 
      nil                 
      clang-tools         
      pyright
      tree-sitter
      gopls
      postgres-language-server
      pgformatter
    ];

    # 2. Plugins

    plugins = with pkgs.vimPlugins; [
      nvim-web-devicons     

      comment-nvim
      {
        plugin = nvim-autopairs;
        type = "lua";
        config = ''
          require("nvim-autopairs").setup {}
        '';
      }


    ];

    # 3. Options and keymap
    initLua = ''
      -- 1. Options
      vim.opt.autoindent = true   
      vim.opt.smartindent = true   
      vim.opt.expandtab = true    
      vim.opt.tabstop = 2
      vim.opt.shiftwidth = 2
      vim.opt.softtabstop = 2
      vim.keymap.set('i', '<C-BS>', '<C-W>', { noremap = true })

      vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = 'Move to left window' })
      vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = 'Move to lower window' })
      vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = 'Move to upper window' })
      vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = 'Move to right window' })

      vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], {noremap = true})

      -- vim.keymap.set('n', '<C-S-j>', ':resize -2<CR>', { desc = 'Decrease height' })
      -- vim.keymap.set('n', '<C-S-k>', ':resize +2<CR>', { desc = 'Increase height' })
      -- vim.keymap.set('n', '<C-S-h>', ':vertical resize -2<CR>', { desc = 'Decrease width' })
      -- vim.keymap.set('n', '<C-S-l>', ':vertical resize +2<CR>', { desc = 'Increate width' })

      local function move_border(direction)
          local current = vim.fn.winnr()
          local step = 2
      
          if direction == 'h' or direction == 'l' then
              local win = current
      
              if vim.fn.winnr('l') == current then
                  win = vim.fn.winnr('h')
              end
      
              if vim.fn.winnr('l') ~= current or win ~= current then
                  vim.fn.win_move_separator(
                      win, direction == 'h' and -step or step
                  )
              end
          else
              local win = current
      
              if vim.fn.winnr('j') == current then
                  win = vim.fn.winnr('k')
              end
      
              if vim.fn.winnr('j') ~= current or win ~= current then
                  vim.fn.win_move_statusline(
                      win, direction == 'k' and -step or step
                  )
              end
          end
      end
      
      vim.keymap.set('n', '<C-S-h>', function()
          move_border('h')
      end, { desc = 'Move border left' })
      
      vim.keymap.set('n', '<C-S-l>', function()
          move_border('l')
      end, { desc = 'Move border right' })
      
      vim.keymap.set('n', '<C-S-k>', function()
          move_border('k')
      end, { desc = 'Move border up' })
      
      vim.keymap.set('n', '<C-S-j>', function()
          move_border('j')
      end, { desc = 'Move border down' })



      vim.opt.number = true
      vim.opt.relativenumber = true
      vim.opt.cursorline = true

      local fcitx_cmd = "fcitx5-remote"
      vim.keymap.set("i", "<Esc>", function()
        vim.fn.system("fcitx5-remote -c")
        
        return "<Esc>"
      end, { expr = true, silent = true })


    '';
  };
}
