{ pkgs, ... }: {

  home.pointerCursor = {
    gtk.enable = true;
    x11.enable = true;
    
    package = pkgs.bibata-cursors;
    
    name = "Bibata-Mordern-Ice"; 
    
    size = 24; 
  };

  # gtk = {
  #   enable = true;

  #   # theme = {
  #   #   name = "catppuccin-mocha-blue-standard";
  #   # 
  #   # package = pkgs.catppuccin-gtk.override {
  #   #     accents = [ "blue" ]; 
  #   #     size = "standard";
  #   #     variant = "mocha";    
  #   #   };
  #   # };

  #   # iconTheme = {
  #   #   name = "Papirus-Dark";
  #   #   package = pkgs.papirus-icon-theme;
  #   # };

  #   font = {
  #     name = "JetBrainsMono Nerd Font";
  #     size = 11;
  #   };

  #   # gtk3.extraConfig = {
  #   #   gtk-application-prefer-dark-theme = 1;
  #   # };
  #   # gtk4.extraConfig = {
  #   #   gtk-application-prefer-dark-theme = 1;
  #   # };
  #   # gtk4.theme = null;
  # };

  # qt = {
  #   enable = true;
  # };

  home.packages = with pkgs; [
    libsForQt5.qtstyleplugins # Plugin tương tự cho Qt5
  ];
  
}
