{pkgs, ...}:
{
  programs.neovim.plugins = with pkgs.vimPlugins; [
    {
      plugin = render-markdown-nvim;
      type = "lua";
      config = ''
 
        require("render-markdown").setup({
          code = {
            disable = { "mermaid" },
          },
        })       
        
      '';
    }
  ];



}
