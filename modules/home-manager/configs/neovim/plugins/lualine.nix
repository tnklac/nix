{ pkgs, ... }:
{
  programs.neovim.plugins = with pkgs.vimPlugins; [
    {
      plugin = lualine-nvim;
      type = "lua";
      config = ''
        local ipynb_ok, ipynb_kernel = pcall(require, "ipynb.kernel")
        local sections = {}
        if ipynb_ok then
          sections.lualine_x = {
            {
              ipynb_kernel.statusline,
              cond = ipynb_kernel.statusline_visible,
              color = ipynb_kernel.statusline_color,
            },
            "encoding",
            "fileformat",
            "filetype",
          }
        end

        require("lualine").setup({
          options = {
            theme = "catppuccin-nvim",
            globalstatus = true,
          },
          sections = sections,
        })
      '';
    }
  ];
}
