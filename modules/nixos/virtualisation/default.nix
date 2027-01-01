{ lib, pkgs, config, ... }:
{
  options.my.virtualisation.docker = {
    enable = lib.mkEnableOption "Docker and container tools";
  };

  config = lib.mkIf config.my.virtualisation.docker.enable {
    virtualisation.docker = {
      enable = true;
      enableOnBoot = false;
    };

    environment.systemPackages = with pkgs; [
      lazydocker
      podman
    ];
  };
}
