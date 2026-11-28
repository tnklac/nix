{pkgs, ...}:
{



  programs.yazi = {
    enable = true;
    shellWrapperName = "y";
    settings = {
        opener = {

          edit = [
          {

            run = '' $EDITOR "$@" '';
            block = true;
            desc = "Edit file";
          }



        ];
          set_wall = [
            {
              run = ''${pkgs.awww}/bin/awww img %s'';
              orphan = true;
              desc = "Set as Wallpaper";
            }
          ];
        };
    
        open = {
          rules = [
            { mime = "image/*"; use = [ "open" "set_wall" ]; }
            { mime = "text/*"; use = [ "edit" ]; }
          ];
        };
      };


  };

}
