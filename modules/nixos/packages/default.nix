{pkgs, config, ...}:
{
  programs = {
    sway = {
      enable =true;
      wrapperFeatures.gtk = true;
      # package = pkgs.swayfx;
    };

    hyprland = {
      enable = true;
    };
    
    dconf.enable = true;
    zsh.enable = true;
    steam = {
      enable = true;
      remotePlay.openFirewall = true;      # Steam Remote Play
      dedicatedServer.openFirewall = true; # Local Server
      localNetworkGameTransfers.openFirewall = true; # Tải game qua LAN giữa các máy
    };
    obs-studio = {
      enable = true;
      package = (
        pkgs.obs-studio.override {
        cudaSupport = true;
        }
      );
      plugins = with pkgs.obs-studio-plugins; [
        wlrobs                    
        obs-pipewire-audio-capture 
        obs-vaapi                 
      ];


    };

  };

  environment.systemPackages = with pkgs; [
    linuxPackages.nvidia_x11 
    cudaPackages.cudatoolkit
    vim
    wget
    git
    power-profiles-daemon
    config.boot.kernelPackages.cpupower
    jdk21
    lshw
    asusctl
    powertop
    wlsunset #bug
    rar
    zip
    unzip
    brightnessctl
    gnome-keyring
    libnotify
    pavucontrol
    bluez
    bluez-tools
    renderdoc
    wl-mirror

    nwg-displays
    nwg-look
    adw-gtk3
    qt6Packages.qt6ct

    vlc
    lazydocker
    tree-sitter
    podman
    egl-wayland
    gpu-screen-recorder
    qt6Packages.qt6ct

    #catppuccin-sddm
    #libsForQt5.qt5.qtgraphicaleffects
    #libsForQt5.qt5.qtquickcontrols2
    #libsForQt5.qt5.qtsvg
    fzf
    sbctl
    upower
    uv
    protonplus
    #qt6.qtdeclarative

    nodejs_latest
    opencode
    discord
    antigravity-cli


    kitty
    btop
    cloudflared
  ];


}
