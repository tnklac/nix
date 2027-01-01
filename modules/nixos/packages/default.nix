{ lib, pkgs, config, ... }:
let
  btopPkg = if config.my.hardware.nvidia.enable then pkgs.btop-cuda else pkgs.btop;
in
{
  options.my.gaming = {
    enable = lib.mkEnableOption "Steam and gaming packages";
  };

  config = {
    programs = {
      hyprland.enable = true;
      dconf.enable = true;
      zsh.enable = true;

      steam = lib.mkIf config.my.gaming.enable {
        enable = true;
        remotePlay.openFirewall = true;
        dedicatedServer.openFirewall = true;
        localNetworkGameTransfers.openFirewall = true;
      };

      obs-studio = {
        enable = true;
        plugins = with pkgs.obs-studio-plugins; [
          wlrobs
          obs-pipewire-audio-capture
          obs-vaapi
        ];
      };
    };

    environment.systemPackages = with pkgs; [
      vim
      wget
      git
      config.boot.kernelPackages.cpupower
      jdk21
      lshw
      rar
      zip
      unzip
      gnome-keyring
      libnotify
      pavucontrol
      renderdoc
      wl-mirror

      nwg-displays
      nwg-look
      adw-gtk3
      qt6Packages.qt6ct

      vlc
      tree-sitter
      gpu-screen-recorder

      fzf
      uv
      nodejs_latest
      opencode
      discord
      antigravity-cli

      kitty
      btopPkg
      cloudflared
    ] ++ lib.optionals config.my.gaming.enable [
      protonplus
    ];
  };
}
