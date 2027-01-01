{pkgs, ...}:


{
	imports = [
		./kitty/default.nix
		./zsh/default.nix
    ./theme/default.nix
    ./yazi/default.nix
		./neovim/default.nix
    ./spicetify/default.nix
	];
}
