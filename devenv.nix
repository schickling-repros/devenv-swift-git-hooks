{ pkgs, ... }:
{
  git-hooks.enable = true;
  git-hooks.hooks.check-quick = {
    enable = true;
    entry = "${pkgs.bash}/bin/bash -c 'true'";
    stages = [ "pre-commit" ];
    pass_filenames = false;
  };
}
