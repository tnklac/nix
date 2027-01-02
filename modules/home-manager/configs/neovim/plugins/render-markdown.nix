{pkgs, ...}:
{
  programs.neovim.plugins = with pkgs.vimPlugins; [
    {
      plugin = render-markdown-nvim;
      type = "lua";
      config = ''
 
        require("render-markdown").setup({
          file_types = { "markdown", "ipynb" },
          code = {
            disable = { "mermaid" },
          },
        })       
        
      '';
    }
  ];



}
