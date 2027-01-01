{ pkgs, lib, ... }:

{
	# Gnome Keyring
  	services.gnome-keyring = {
		enable = true;
  	  	components = ["secrets" "ssh"];
  	};

    services.playerctld.enable = true;

    services.hypridle = {
      enable = true;
      settings = {
        general = {
          lock_cmd = "pidof hyprlock || hyprlock";
          before_sleep_cmd = "loginctl lock-session";
          after_sleep_cmd = "hyprctl dispatch dpms on";
        };

        listener = [
          # Dim screen & turn off keyboard backlight after 2.5 min
          {
            timeout = 150;
            on-timeout = "brightnessctl -s set 10 && brightnessctl -sd asus::kbd_backlight set 0";
            on-resume = "brightnessctl -r && brightnessctl -rd asus::kbd_backlight";
          }
          # Lock screen after 5 min
          {
            timeout = 300;
            on-timeout = "loginctl lock-session";
          }
          # Turn off display after 7 min
          {
            timeout = 420;
            on-timeout = "hyprctl dispatch dpms off";
            on-resume = "hyprctl dispatch dpms on";
          }
          # Suspend after 10 min
          {
            timeout = 600;
            on-timeout = "systemctl suspend";
          }
        ];
      };
    };

  	# Mpris Proxy (Bluetooth media control)


  	systemd.user.services.mpris-proxy = {
      Unit = {
        Description = "Mpris proxy";
        After = [ "network.target" "sound.target" ];
      };

      Service = {
        ExecStart = "${pkgs.bluez}/bin/mpris-proxy";
      };

      Install = {
        WantedBy = [ "default.target" ];
      };
    };
}
