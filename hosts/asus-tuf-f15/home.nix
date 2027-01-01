{ username, ... }:
{
  imports = [
    ../../modules/home-manager/default.nix
  ];

  programs.home-manager.enable = true;

  home = {
    username = username;
    homeDirectory = "/home/${username}";
    stateVersion = "24.05";
    pointerCursor.enable = true;
    sessionVariables = {
      TERMINAL = "kitty";
      TERM = "xterm-256color";
    };
  };
}
