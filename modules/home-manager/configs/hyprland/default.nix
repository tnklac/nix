{ pkgs, ... }:
{
  # Hyprland Lua config managed by Home Manager
  # Note: ~/.config/hypr/noctalia.lua is intentionally left unmanaged so noctalia can update themes dynamically
  xdg.configFile."hypr/hyprland.lua".source = ./hyprland.lua;
  xdg.configFile."hypr/plugins/libhy3.so".source = "${pkgs.hyprlandPlugins.hy3}/lib/libhy3.so";
}
