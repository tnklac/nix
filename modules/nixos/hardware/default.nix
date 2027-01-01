{lib, pkgs, ...}:
let
  onPowerChange = pkgs.writeShellScript "on-power-change" ''
    MODE="$1"
    if [ "$MODE" = "ac" ]; then
      RATE="144"
      NO_TURBO="0"
      PL1="80000000"
      PL2="83000000"
      MMIO_PL2="105000000"
    else
      RATE="60"
      NO_TURBO="1"
      PL1="15000000"
      PL2="20000000"
      MMIO_PL2="20000000"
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

    # 2. Hyprland eDP-1 refresh rate (if session is active)
    HYPR_DIR="/run/user/1000/hypr"
    if [ -d "$HYPR_DIR" ]; then
      for sock in "$HYPR_DIR"/*/.socket.sock; do
        [ -S "$sock" ] || continue
        SIG="$(basename "$(dirname "$sock")")"
        ${pkgs.util-linux}/bin/runuser -u cyme -- \
          env XDG_RUNTIME_DIR="/run/user/1000" HYPRLAND_INSTANCE_SIGNATURE="$SIG" \
          ${pkgs.hyprland}/bin/hyprctl eval "hl.monitor({ output = \"eDP-1\", mode = \"1920x1080@''${RATE}Hz\", position = \"0x0\", scale = 1 })" >/dev/null 2>&1 || true
      done
    fi
  '';
in
{
  imports = [
    ./bluetooth.nix
    ./nvidia.nix
  ];
  # extra config

  hardware.graphics = {
    enable = true;
    enable32Bit = true;


    extraPackages = with pkgs; [
      intel-media-driver   
      intel-vaapi-driver   
      libva-vdpau-driver
      libvdpau-va-gl
    ];
  };

  # Enable Runtime PM for non-NVIDIA PCI devices (NVMe, VMD, Wi-Fi, LAN, chipset)
  # without touching USB mouse/keyboard autosuspend
  # Auto-switch CPU Turbo/RAPL + eDP-1 refresh rate on AC / Battery
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}!="0x10de", ATTR{power/control}="auto"
    ACTION=="change", SUBSYSTEM=="power_supply", KERNEL=="ACAD", ENV{POWER_SUPPLY_ONLINE}=="1", RUN+="${onPowerChange} ac"
    ACTION=="change", SUBSYSTEM=="power_supply", KERNEL=="ACAD", ENV{POWER_SUPPLY_ONLINE}=="0", RUN+="${onPowerChange} bat"
  '';

  # Apply initial AC/Battery CPU limits at boot
  systemd.services.power-tuning-init = {
    description = "Apply initial AC/Battery CPU Turbo and RAPL limits";
    wantedBy = [ "multi-user.target" ];
    after = [ "asusd.service" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = pkgs.writeShellScript "power-tuning-init" ''
        if [ "$(cat /sys/class/power_supply/ACAD/online 2>/dev/null)" = "1" ]; then
          ${onPowerChange} ac
        else
          ${onPowerChange} bat
        fi
      '';
    };
  };
}
