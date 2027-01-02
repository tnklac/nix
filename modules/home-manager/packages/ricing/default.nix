{pkgs, ...}:

{
	home.packages = with pkgs; [
		#graphite-gtk-theme
    		papirus-icon-theme
        adw-gtk3
        qt6Packages.qt6ct
        nwg-displays
        nwg-look
    		# btop
        nitch
    #pamixer
    #pulseaudio
	];
}
