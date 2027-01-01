{ lib, pkgs, config, username, ... }:
{
  users.users.${username} = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "input"
      "video"
      "audio"
      "render"
    ] ++ lib.optionals config.my.virtualisation.docker.enable [ "docker" ];

    packages = with pkgs; [
      tree
    ];

    shell = pkgs.zsh;
  };
}
