{ pkgs, ... }:

{
  home.packages = with pkgs; [
    sqls
    sql-formatter

    ripgrep
    fzf
    tree
    cloudflared
    wl-clipboard
    imagemagick
  ];
}
