{ pkgs, ... }:
let
  ipynbWithParser = pkgs.vimPlugins.ipynb-nvim.overrideAttrs (old: {
    nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.gcc ];
    postInstall = (old.postInstall or "") + ''
      mkdir -p $out/parser $out/queries
      cc -shared -fPIC -O2 \
        -I $out/tree-sitter-ipynb/src \
        $out/tree-sitter-ipynb/src/parser.c \
        $out/tree-sitter-ipynb/src/scanner.c \
        -o $out/parser/ipynb.so
      cp -r $out/tree-sitter-ipynb/queries/ipynb $out/queries/ipynb
    '';
  });
in
{
  programs.neovim.plugins = with pkgs.vimPlugins; [
    {
      plugin = snacks-nvim;
      type = "lua";
      config = ''
        require("snacks").setup({
          image = { enabled = true },
        })
      '';
    }
    {
      plugin = ipynbWithParser;
      type = "lua";
      config = ''
        require("ipynb").setup({})
      '';
    }
  ];
}
