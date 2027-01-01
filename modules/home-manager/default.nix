{ ...}:
{
  imports = [
    ./configs/default.nix
    ./packages/default.nix
    ./services/default.nix
  ];

  home.sessionPath = [
      "$HOME/.local/bin"
  ];


}
