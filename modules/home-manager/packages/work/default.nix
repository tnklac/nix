{pkgs, config,...}: 

{
	home.packages = with pkgs; [
    		vscode
    		obsidian
    		# mysql-workbench
        jdk21
        nodejs_latest
        uv
        opencode
        antigravity-cli
        renderdoc
	];

  programs.firefox = {
    enable = true;
    profiles.default = {
      id = 0;
      name = "default";
      isDefault = true;
    };

    configPath = "${config.xdg.configHome}/mozilla/firefox";
    profiles = {
      tor-mode = {
        id = 1;
        name = "tor-mode";
        settings = {
          "network.proxy.type" = 1;
          "network.proxy.socks" = "127.0.0.1";
          "network.proxy.socks_port" = 9050;
          "network.proxy.socks_version" = 5;
          "network.proxy.socks_remote_dns" = true;
          "media.peerconnection.enabled" = false;
        };
      };

      guest = {
        id = 2;
        name = "guest";
      };
    };
  };

  programs.brave = {
    enable = true;
  };
}
