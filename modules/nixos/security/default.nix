{ pkgs, config, ... }:
let
  btopPkg = if config.my.hardware.nvidia.enable then pkgs.btop-cuda else pkgs.btop;
in
{
  security = {
    polkit.enable = true;
    wrappers = {
      btop = {
        owner = "root";
        group = "root";
        source = "${btopPkg}/bin/btop";
        capabilities = "cap_perfmon+ep";
      };
    };
  };
}
