{lib, pkgs, ...}:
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
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}!="0x10de", ATTR{power/control}="auto"
  '';
}
