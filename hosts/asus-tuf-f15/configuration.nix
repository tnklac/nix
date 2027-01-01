{ ... }:
{
  imports = [
    ./hardware-configuration.nix
  ];

  my = {
    boot = {
      secureBoot = true;
      latestKernel = true;
    };

    gaming.enable = true;
    virtualisation.docker.enable = true;

    hardware = {
      intel.enable = true;
      asus.enable = true;
      bluetooth.enable = true;

      nvidia = {
        enable = true;
        intelBusId = "PCI:0:2:0";
        nvidiaBusId = "PCI:1:0:0";
        integratedSpecialisation = true;
      };

      laptop = {
        enable = true;
        powerTrigger = {
          enable = true;
          acAdapter = "ACAD";
          output = "eDP-1";
          resolution = "1920x1080";
          acRefreshRate = 144;
          batRefreshRate = 60;
          acPl1 = 80000000;
          acPl2 = 83000000;
          acMmioPl2 = 105000000;
          batPl1 = 15000000;
          batPl2 = 20000000;
        };
      };
    };
  };

  system.stateVersion = "25.11";
}
