{pkgs, ...}:


{
	home.packages = with pkgs ; [
    lua-language-server
    nil
    clang-tools
    pyright
    #gcc
    sqls
    sql-formatter
    postgres-language-server

    openvpn


    
    ripgrep
    zsh-powerlevel10k
    gparted
    steam-run
    wl-clipboard
    imagemagick
  ];
}
