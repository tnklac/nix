{ lib, pkgs, config, ... }:
let
  cfg = config.my.boot;
in
{
  options.my.boot = {
    secureBoot = lib.mkEnableOption "Limine Secure Boot via sbctl";
    latestKernel = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Use latest Linux kernel packages";
    };
  };

  config = {
    boot = {
      loader = {
        systemd-boot.enable = false;
        limine = {
          enable = true;
          secureBoot.enable = cfg.secureBoot;
        };
        efi.canTouchEfiVariables = true;
      };

      kernelPackages = lib.mkIf cfg.latestKernel pkgs.linuxPackages_latest;

      extraModprobeConfig = ''
        options snd_hda_intel power_save=1
      '';

      kernel.sysctl = {
        "kernel.nmi_watchdog" = 0;
        "vm.dirty_writeback_centisecs" = 1500;
      };
    };

    environment.systemPackages = lib.optionals cfg.secureBoot [ pkgs.sbctl ];
  };
}
