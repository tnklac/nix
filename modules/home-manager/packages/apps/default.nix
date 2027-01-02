{ pkgs, inputs, ... }:

{
  imports = [
    inputs.zalo-for-linux.homeManagerModules.default
  ];

  programs.zalo.enable = true;

  home.packages = with pkgs; [
    libreoffice
    discord
    vlc
    gpu-screen-recorder
    wl-mirror
  ];
}
