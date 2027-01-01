{pkgs, ...}:
{
  security = {
  	polkit.enable = true;
    wrappers = {
      btop = {
        owner = "root";
        group = "root";
        source = "${pkgs.btop-cuda}/bin/btop";
        capabilities = "cap_perfmon+ep";
      };
    };

  };

}
