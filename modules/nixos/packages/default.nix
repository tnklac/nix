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
        extraPackages = with pkgs; [
          bibata-cursors
        ];
      };

      obs-studio.enable = true;
    };

    environment.systemPackages = with pkgs; [
      vim
      wget
      git
      config.boot.kernelPackages.cpupower
      lshw
      gparted
      openvpn
      rar
      zip
      unzip
      libnotify
      pavucontrol
      btopPkg
    ] ++ lib.optionals config.my.gaming.enable [
      protonplus
    ];
  };
}
