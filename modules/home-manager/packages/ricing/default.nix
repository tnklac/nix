{pkgs, ...}:

{
	home.packages = with pkgs; [
		#graphite-gtk-theme
    		papirus-icon-theme
    		# btop
        nitch
    #for testing, not for real using
        quickshell
    #pamixer
    #pulseaudio
	];
}
