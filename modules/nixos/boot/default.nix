{lib, ...}:
{
	boot = {
		loader.systemd-boot.enable=false;

    loader.limine.enable = true;
    loader.limine.secureBoot.enable = true;

		#loader.grub = {
    #			enable = true;
    #			
    #			device = "nodev"; 
    #			
    #			efiSupport = true;
    #			
    #			# dual-boot
    #			useOSProber = true;
    #			
    #			#snapshot limits
    #			configurationLimit = 10;

		#};

    #loader.systemd-boot.enable = lib.mkForce false;
    #loader.efi.efiSysMountPoint = "/boot";


    #lanzaboote = {
    #  enable = true;
    #  pkiBundle = "/var/lib/sbctl";
    #};

		loader.efi.canTouchEfiVariables = true;
		kernelParams = [
      #"i915.enable_psr=2"
      "i915.enable_fbc=1"
      "nvme_core.default_ps_max_latency_us=5500"
      "pcie_aspm=force"
      #"maxcpus=4"
    ];

    extraModprobeConfig = ''
      options snd_hda_intel power_save=1
    '';

    kernel.sysctl = {
      "kernel.nmi_watchdog" = 0;
      "vm.dirty_writeback_centisecs" = 1500;
    };

	};


}
