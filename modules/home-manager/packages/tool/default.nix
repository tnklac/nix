{ pkgs, ... }:

{
  home.packages = with pkgs; [
    sql-formatter

    ripgrep
    fzf
    tree
    cloudflared
    wl-clipboard
    imagemagick
  ];
}
