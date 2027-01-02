{ lib, pkgs, config, ... }:
let
  cfg = config.my.font;
in
{
  options.my.font = {
    name = lib.mkOption {
      type = lib.types.str;
      default = "CaskaydiaCove Nerd Font";
      description = "Primary UI and terminal font family across the system";
    };
    size = lib.mkOption {
      type = lib.types.int;
      default = 11;
      description = "Default UI font size";
    };
  };

  config = {
    fonts.packages = with pkgs; [
      adwaita-fonts
      font-awesome
      nerd-fonts.jetbrains-mono
      nerd-fonts.caskaydia-cove
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
    ];

    fonts.fontconfig = {
      enable = true;
      defaultFonts = {
        monospace = [ cfg.name "Noto Color Emoji" ];
        sansSerif = [ cfg.name "Noto Sans" "Noto Color Emoji" ];
        serif = [ "Noto Serif" "Noto Color Emoji" ];
        emoji = [ "Noto Color Emoji" ];
      };
    };
  };
}
