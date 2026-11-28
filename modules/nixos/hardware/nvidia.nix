{lib, pkgs, config, ...}:
{

  hardware = {

	nvidia = {
  		modesetting.enable = true;
      powerManagement.enable = false;
      #powerManagement.finegrained = true;
      open = true;
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.stable;
        	
      prime = {
        #offload.enable = true;
        #offload.enableOffloadCmd = true;
        intelBusId = "PCI:0:2:0";
        nvidiaBusId = "PCI:1:0:0";
      };

  	};
  };
}
