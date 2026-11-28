{pkgs, lib, ...}:
{
  wayland.windowManager.sway.config = {
    window.commands = [
      {
        command = "floating enable";
        criteria = { app_id = ".blueman-manager-wrapped"; };
      }
      {
        command = "floating enable";
        criteria = { app_id = "org.pulseaudio.pavucontrol"; };
      }
    ];
  };
}
