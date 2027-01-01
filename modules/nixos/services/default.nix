{lib, pkgs, ...}:
{
  services = {

    upower.enable = true;

    switcherooControl.enable = true;
    #desktopManager.cosmic.enable = true;



    xserver = {
      enable = true;
      videoDrivers = [
      "modesetting"
      "nvidia"
      ];
    };



    # tor = {
    #   enable = true;
    #   client.enable = true;
    # };

    thermald.enable = true;



    




    blueman.enable = true;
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

    power-profiles-daemon.enable = true;
    



    #mysql = {
    #  enable = true;
    #  package = pkgs.mysql84;
    #};


    #postgresql = {
    #  enable = true;
    #  package = pkgs.postgresql;
    #};

    # greetd.enable = lib.mkDefault false;

    displayManager.ly = {
      enable = true;
      settings = {
        animation = "colormix";
        clock = "%c";
        bigclock = "en";
        vi_mode = true;
      };
    };

    # displayManager.noctalia-greeter = {
    #   enable = true;
    #   settings = {
    #     cursor.size = 24;
    #     keyboard.layout = "us";
    #   };
    #   cursorTheme = {
    #     package = pkgs.bibata-cursors;
    #     name = "Bibata-Modern-Ice";
    #   };
    # };

    #displayManager = {
    #  sddm.enable = true;
    #  sddm.wayland.enable = true;
    #  sddm.theme = "catppuccin-mocha-mauve";
    #  sddm.package = pkgs.kdePackages.sddm;
    #};

    openssh.enable = true;

  };

  # systemd.services.mysql.wantedBy = lib.mkForce [];

}
