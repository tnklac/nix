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
        };
    
        open = {
          rules = [
            { mime = "image/*"; use = [ "open" ]; }
            { mime = "text/*"; use = [ "edit" ]; }
          ];
        };
      };


  };

}
