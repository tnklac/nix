{ lib, config, ... }:
{
  options.my.services.ssh = {
    enable = lib.mkEnableOption "OpenSSH server (hardened: key-only, no root login)";
  };

  config = {
    services = {
      xserver = {
        enable = true;
        videoDrivers = lib.mkDefault [ "modesetting" ];
      };

      pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
      };

      libinput = {
        enable = true;
        touchpad = {
          naturalScrolling = true;
          tapping = true;
          disableWhileTyping = true;
          clickMethod = "clickfinger";
        };
      };

      displayManager.ly = {
        enable = true;
        settings = {
          animation = "colormix";
          clock = "%c";
          bigclock = "en";
          vi_mode = true;
        };
      };

      gnome.gnome-keyring.enable = true;

      openssh = lib.mkIf config.my.services.ssh.enable {
        enable = true;
        settings = {
          PermitRootLogin = "no";
          PasswordAuthentication = false;
        };
      };
    };
  };
}
