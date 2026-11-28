{pkgs, ...}:
{
  
  programs.neovim.plugins = with pkgs.vimPlugins; [
      nvim-treesitter.withAllGrammars
      #nvim-treesitter-parsers.cpp
      #(nvim-treesitter.withPlugins (p: [
      #  p.tree-sitter-nix
      #  p.tree-sitter-vim
      #  p.tree-sitter-bash
      #  p.tree-sitter-lua
      #  p.tree-sitter-python
      #  p.tree-sitter-json
      #  p.tree-sitter-cpp
      #  p.tree-sitter-markdown
      #  p.tree-sitter-markdown_inline
      #]))





  ];

  programs.neovim.initLua = ''
    -- require('nvim-treesitter').setup({
    --   highlight = {
    --     enable = true,
    --     additional_vim_regex_highlighting = false,
    --   }
    -- })
    -- require'nvim-treesitter'.install{'nix', 'lua', 'python', 'javascript', 'cpp', 'markdown', 'markdown_inline', 'sql', 'golang}
    -- -- require('nvim-treesitter').install {'cpp'}


    -- vim.api.nvim_create_autocmd('FileType', {
    --   pattern = { 'markdown','py', 'cpp', 'nix', 'sql'},
    --   -- pattern = {'cpp'},
    --   callback = function() vim.treesitter.start() end,
    -- })














      vim.opt.termguicolors = true
      vim.cmd("syntax enable")

      -- Enable Tree-sitter for all supported filetypes
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "*",
        callback = function(args)
          pcall(vim.treesitter.start, args.buf)
        end,
      })

      vim.diagnostic.config({
        virtual_text = {
          prefix = "●",
          spacing = 4,
          source = "if_many",
        },
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
      })
      
  '';




}
