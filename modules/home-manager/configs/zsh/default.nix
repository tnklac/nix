{ pkgs, hostName, ... }:

{
	programs.zsh = {
		enable = true;
		autosuggestion.enable = true;
		shellAliases = {
			upd = "nix flake update --flake ~/nixos";
			upg = "sudo nixos-rebuild switch --flake ~/nixos#${hostName}";
			gc = "sudo nix-collect-garbage -d";
			hgc = "nix-collect-garbage -d";
		};

		history.size = 1000;

		oh-my-zsh = {
			enable = true;
			plugins = ["git"];
			theme = "bira";
		};

		initContent = ''
nitch
source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
source ~/.p10k.zsh
bindkey '^H' backward-kill-word
		'';



	};
}
