{ lib, pkgs, config, ... }:
let
  cfg = config.my.hardware.nvidia;
in
{
  options.my.hardware.nvidia = {
    enable = lib.mkEnableOption "NVIDIA discrete GPU support";
    intelBusId = lib.mkOption {
      type = lib.types.str;
      default = "";
      description = "Intel iGPU PCI Bus ID for PRIME (e.g. PCI:0:2:0)";
    };
    nvidiaBusId = lib.mkOption {
      type = lib.types.str;
      default = "";
      description = "NVIDIA dGPU PCI Bus ID for PRIME (e.g. PCI:1:0:0)";
    };
    integratedSpecialisation = lib.mkEnableOption "Boot specialisation that powers off NVIDIA dGPU completely";
  };

  config = lib.mkIf cfg.enable {
    services.xserver.videoDrivers = [
      "modesetting"
      "nvidia"
    ];

    boot.kernelParams = [ "nvidia-drm.modeset=1" ];

    environment.sessionVariables = {
      __GLX_VENDOR_LIBRARY_NAME = "nvidia";
      LIBVA_DRIVER_NAME = "nvidia";
    };

    hardware.nvidia = {
      modesetting.enable = true;
      powerManagement.enable = false;
      open = true;
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.stable;

      prime = lib.mkIf (cfg.intelBusId != "" && cfg.nvidiaBusId != "") {
        inherit (cfg) intelBusId nvidiaBusId;
      };
    };

    environment.systemPackages = with pkgs; [
      cudaPackages.cudatoolkit
      egl-wayland
    ];

    specialisation = lib.mkIf cfg.integratedSpecialisation {
      integrated.configuration = {
        services.xserver.videoDrivers = lib.mkForce [ "modesetting" ];
        environment.sessionVariables = {
          __GLX_VENDOR_LIBRARY_NAME = lib.mkForce "mesa";
          LIBVA_DRIVER_NAME = lib.mkForce "iHD";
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
  };
}
