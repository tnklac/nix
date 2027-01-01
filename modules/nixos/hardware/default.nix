{ lib, pkgs, config, username, ... }:
let
  cfg = config.my.hardware;
  pt = cfg.laptop.powerTrigger;

  onPowerChange = pkgs.writeShellScript "on-power-change" ''
    MODE="$1"
    if [ "$MODE" = "ac" ]; then
      RATE="${toString pt.acRefreshRate}"
      NO_TURBO="0"
      PL1="${toString pt.acPl1}"
      PL2="${toString pt.acPl2}"
      MMIO_PL2="${toString pt.acMmioPl2}"
    else
      RATE="${toString pt.batRefreshRate}"
      NO_TURBO="1"
      PL1="${toString pt.batPl1}"
      PL2="${toString pt.batPl2}"
      MMIO_PL2="${toString pt.batPl2}"
    fi

    # 1. CPU Turbo Boost & Intel RAPL PL1/PL2
    [ -w /sys/devices/system/cpu/intel_pstate/no_turbo ] && \
      echo "$NO_TURBO" > /sys/devices/system/cpu/intel_pstate/no_turbo || true
    [ -w /sys/class/powercap/intel-rapl:0/constraint_0_power_limit_uw ] && \
      echo "$PL1" > /sys/class/powercap/intel-rapl:0/constraint_0_power_limit_uw || true
    [ -w /sys/class/powercap/intel-rapl:0/constraint_1_power_limit_uw ] && \
      echo "$PL2" > /sys/class/powercap/intel-rapl:0/constraint_1_power_limit_uw || true
    [ -w /sys/class/powercap/intel-rapl-mmio:0/constraint_0_power_limit_uw ] && \
      echo "$PL1" > /sys/class/powercap/intel-rapl-mmio:0/constraint_0_power_limit_uw || true
    [ -w /sys/class/powercap/intel-rapl-mmio:0/constraint_1_power_limit_uw ] && \
      echo "$MMIO_PL2" > /sys/class/powercap/intel-rapl-mmio:0/constraint_1_power_limit_uw || true

    # 2. Hyprland display refresh rate (if session is active)
    USER_UID="$(${pkgs.coreutils}/bin/id -u "${username}" 2>/dev/null || echo 1000)"
    HYPR_DIR="/run/user/$USER_UID/hypr"
    if [ -d "$HYPR_DIR" ]; then
      for sock in "$HYPR_DIR"/*/.socket.sock; do
        [ -S "$sock" ] || continue
        SIG="$(${pkgs.coreutils}/bin/basename "$(${pkgs.coreutils}/bin/dirname "$sock")")"
        ${pkgs.util-linux}/bin/runuser -u "${username}" -- \
          ${pkgs.coreutils}/bin/env XDG_RUNTIME_DIR="/run/user/$USER_UID" HYPRLAND_INSTANCE_SIGNATURE="$SIG" \
          ${pkgs.hyprland}/bin/hyprctl eval "hl.monitor({ output = \"${pt.output}\", mode = \"${pt.resolution}@''${RATE}Hz\", position = \"0x0\", scale = 1 })" >/dev/null 2>&1 || true
      done
    fi
  '';
in
{
  imports = [
    ./bluetooth.nix
    ./nvidia.nix
  ];

  options.my.hardware = {
    intel.enable = lib.mkEnableOption "Intel iGPU acceleration, FBC, and thermald";
    asus.enable = lib.mkEnableOption "ASUS laptop daemon (asusd and asusctl)";

    laptop = {
      enable = lib.mkEnableOption "Laptop power management (upower, ppd, PCIe/NVMe tuning)";
      powerTrigger = {
        enable = lib.mkEnableOption "Automatic AC/Battery CPU Turbo/RAPL and refresh rate trigger";
        acAdapter = lib.mkOption { type = lib.types.str; default = "ACAD"; };
        output = lib.mkOption { type = lib.types.str; default = "eDP-1"; };
        resolution = lib.mkOption { type = lib.types.str; default = "1920x1080"; };
        acRefreshRate = lib.mkOption { type = lib.types.int; default = 144; };
        batRefreshRate = lib.mkOption { type = lib.types.int; default = 60; };
        acPl1 = lib.mkOption { type = lib.types.int; default = 80000000; };
        acPl2 = lib.mkOption { type = lib.types.int; default = 83000000; };
        acMmioPl2 = lib.mkOption { type = lib.types.int; default = 105000000; };
        batPl1 = lib.mkOption { type = lib.types.int; default = 15000000; };
        batPl2 = lib.mkOption { type = lib.types.int; default = 20000000; };
      };
    };
  };

  config = lib.mkMerge [
    # Common graphics support for all machines
    {
      hardware.graphics = {
        enable = true;
        enable32Bit = true;
      };
    }

    # Intel CPU / iGPU
    (lib.mkIf cfg.intel.enable {
      hardware.graphics.extraPackages = with pkgs; [
        intel-media-driver
        intel-vaapi-driver
        libva-vdpau-driver
        libvdpau-va-gl
      ];

      services.thermald.enable = true;
      boot.kernelParams = [ "i915.enable_fbc=1" ];
    })

    # ASUS laptop utilities
    (lib.mkIf cfg.asus.enable {
      services.asusd.enable = true;
      environment.systemPackages = [ pkgs.asusctl ];
    })

    # Laptop power saving & tools
    (lib.mkIf cfg.laptop.enable {
      services = {
        upower.enable = true;
        power-profiles-daemon.enable = true;
        switcherooControl.enable = true;
      };

      boot.kernelParams = [
        "nvme_core.default_ps_max_latency_us=5500"
        "pcie_aspm=force"
      ];

      # Enable Runtime PM for non-NVIDIA PCI devices without touching USB mouse/keyboard
      services.udev.extraRules = ''
        ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}!="0x10de", ATTR{power/control}="auto"
      '';

      environment.systemPackages = with pkgs; [
        power-profiles-daemon
        powertop
        upower
        brightnessctl
      ];
    })

    # AC/Battery automatic CPU + refresh rate trigger
    (lib.mkIf (cfg.laptop.enable && pt.enable) {
      services.udev.extraRules = ''
        ACTION=="change", SUBSYSTEM=="power_supply", KERNEL=="${pt.acAdapter}", ENV{POWER_SUPPLY_ONLINE}=="1", RUN+="${onPowerChange} ac"
        ACTION=="change", SUBSYSTEM=="power_supply", KERNEL=="${pt.acAdapter}", ENV{POWER_SUPPLY_ONLINE}=="0", RUN+="${onPowerChange} bat"
      '';

      systemd.services.power-tuning-init = {
        description = "Apply initial AC/Battery CPU Turbo and RAPL limits";
        wantedBy = [ "multi-user.target" ];
        after = lib.optionals cfg.asus.enable [ "asusd.service" ];
        serviceConfig = {
          Type = "oneshot";
          ExecStart = pkgs.writeShellScript "power-tuning-init" ''
            if [ "$(${pkgs.coreutils}/bin/cat /sys/class/power_supply/${pt.acAdapter}/online 2>/dev/null)" = "1" ]; then
              ${onPowerChange} ac
            else
              ${onPowerChange} bat
            fi
          '';
        };
      };
    })
  ];
}
