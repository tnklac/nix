{...} :
{
	wayland.windowManager.hyprland = {
		enable = true;
    xwayland.enable = true;
    configType = "hyprlang";
    settings = {
			"$USERCONFIG" = "~/.config/hypr/configs";
			source = [
			"~/.cache/wallust/colors-hypr.conf"
			"$USERCONFIG/default.conf"
			"$USERCONFIG/startup.conf"
			"$USERCONFIG/monitors.conf"
			"$USERCONFIG/decoration.conf"
			"$USERCONFIG/input.conf"
			"$USERCONFIG/keybinds.conf"
			"$USERCONFIG/environment.conf"
			];
		};
  };
}

