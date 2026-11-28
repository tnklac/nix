{pkgs, libs,...}:

{

  wayland.windowManager.sway = {
    config = rec {
      output = {
        "eDP-1" = {
          mode = "1920x1080@60Hz";
          pos = "0 0";
        };
        "HDMI-A-1" = {
          mode = "1920x1080@100Hz";
          pos = "1920 0";

        };
      };
    };
  };
}
