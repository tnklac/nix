# NixOS Configuration

My personal NixOS setup, built to be clean, comfortable for daily work, and easy to set up on new machines.

## What's Inside

- **Desktop**: Hyprland + Noctalia Shell
- **Terminal & Editor**: Kitty, Zsh (Powerlevel10k), Neovim, Yazi
- **Daily Apps**: Brave, Firefox, VS Code, Obsidian, Discord, Spotify (Spicetify)
- **Modular Extras**: Optional toggles for Laptop battery saving, Intel/NVIDIA GPUs, ASUS controls, Gaming (Steam), Docker, and Secure Boot

## Structure

```text
.
├── flake.nix          # Entry point & list of machines
├── hosts/             # Per-machine settings (hardware & feature toggles)
│   └── asus-tuf-f15/
└── modules/
    ├── nixos/         # Shared system modules
    └── home-manager/  # Shared user apps & configs
```

## Deploy on an Existing Machine

1. Clone this repository:
   ```bash
   git clone https://github.com/tnklac/nix.git ~/nixos
   cd ~/nixos
   ```
2. Apply the configuration:
   ```bash
   sudo nixos-rebuild switch --flake ~/nixos#cyme-asus
   ```

## Deploy on a New Machine

1. **Create a new host folder**:
   ```bash
   mkdir -p ~/nixos/hosts/my-pc
   ```
2. **Generate your hardware config**:
   ```bash
   nixos-generate-config --show-hardware-config > ~/nixos/hosts/my-pc/hardware-configuration.nix
   ```
3. **Copy `configuration.nix` and `home.nix`** from `hosts/asus-tuf-f15/` into `hosts/my-pc/`, then turn on only what your new machine needs:
   ```nix
   my = {
     boot.secureBoot = false; # keep false on first install
     gaming.enable = false;
     virtualisation.docker.enable = true;

     hardware = {
       intel.enable = true;
       nvidia.enable = false;
       asus.enable = false;
       laptop.enable = true;
     };
   };
   ```
4. **Register the new machine** in `flake.nix`:
   ```nix
   my-pc = mkHost {
     hostName = "my-pc";
     hostPath = ./hosts/my-pc;
   };
   ```
5. **Stage the new files and build**:
   ```bash
   git add hosts/my-pc
   sudo nixos-rebuild switch --flake ~/nixos#my-pc
   ```

## Handy Shell Shortcuts

- `upg` — rebuild and apply the current machine's config
- `upd` — update flake inputs (`flake.lock`)
- `gc` — clean up old system generations and free disk space
