{ lib, pkgs, config, ... }:
let
  cfg = config.my.hardware.bluetooth;
in
{
  options.my.hardware.bluetooth = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enable Bluetooth support";
    };
  };

  config = lib.mkIf cfg.enable {
    hardware.bluetooth = {
      enable = true;
      settings = {
        General.Experimental = true;
        General.FastConnectable = true;
        Policy.AutoEnable = true;
      };
    };

    environment.systemPackages = with pkgs; [
      bluez
      bluez-tools
    ];
  };
}
