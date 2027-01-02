{pkgs, ...}:

{
	home.packages = with pkgs; [
		#graphite-gtk-theme
        nwg-displays
        nwg-look
    		# btop
        nitch
    #pamixer
    #pulseaudio
	];
}
