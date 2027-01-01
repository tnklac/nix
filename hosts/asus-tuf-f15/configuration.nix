{pkgs, inputs, ... }:
{

  nixpkgs.config.allowUnfree = true;
  imports =
    [
      ./hardware-configuration.nix
      inputs.home-manager.nixosModules.default
      ../../modules/nixos/default.nix

    ];

# CACHE CONFIGURATION
  nix.settings = {
    substituters = [
      "https://cache.nixos.org/"           # It's a must!
      "https://nix-community.cachix.org"   # Community cache
    ];

    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" # default key
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=" # community key
    ];
  };





  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };

  programs.nix-ld.enable = true;

  environment.sessionVariables = {
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    LIBVA_DRIVER_NAME = "nvidia";
    NIXOS_OZONE_WL = "1";
  };








  
  
  services = {
    # tailscale.enable = true;
    asusd = {
      enable = true;
      #enableUserService = true;
    };

    resolved = {
      enable = true;


      # settings = {
      #   Resolve = {
      #     DNS = "1.1.1.1#cloudflare-dns.com 2606:4700:4700::1111#cloudflare-dns.com";
      #     DNSOverTLS = "yes";
      #     DNSSEC = "true";
      #     Domains = [ "~." ];
      #     FallbackDNS = [ "1.0.0.1#cloudflare-dns.com" "2606:4700:4700::1001#cloudflare-dns.com" ];
      #   };
      # };

      # settings = {
      #   Resolve = {
      #     DNS = "8.8.8.8#dns.google 8.8.4.4#dns.google";
      #     DNSOverTLS = "yes";
      #     DNSSEC = "true";
      #     Domains = [ "~." ];
      #     FallbackDNS = [];
      #   };
      # };


    };
  };



  boot.kernelParams = [ "nvidia-drm.modeset=1" ];
  boot.kernelPackages = pkgs.linuxPackages_latest;




  home-manager = {
  useGlobalPkgs = true;
  useUserPackages = true;
        extraSpecialArgs = {inherit inputs;};
        users = {
        	"cyme" = import ./home.nix;
        };
  };

  specialisation = {

    integrated.configuration = {
      services.xserver.videoDrivers = pkgs.lib.mkForce ["modesetting"];
      environment.sessionVariables = {
        __GLX_VENDOR_LIBRARY_NAME = pkgs.lib.mkForce "mesa";
        LIBVA_DRIVER_NAME = pkgs.lib.mkForce "iHD";
      };

      boot.blacklistedKernelModules = [
        "nouveau"
        "nvidia"
        "nvidia_drm"
        "nvidia_modeset"
        "nvidia_uvm"
      ];

      # Power off NVIDIA dGPU (VGA + Audio) completely on PCI bus
      services.udev.extraRules = ''
        # Remove NVIDIA Audio devices, if present
        ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x040300", ATTR{power/control}="auto", ATTR{remove}="1"
        # Remove NVIDIA VGA/3D controller devices
        ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x03[0-9]*", ATTR{power/control}="auto", ATTR{remove}="1"
      '';
    };
  };






  system.stateVersion = "25.11"; # Did you read the comment?

  #flakes
  nix.settings.experimental-features = [
	"nix-command" "flakes"
  ];

}

