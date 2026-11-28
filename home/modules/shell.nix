{ config, pkgs, ... }:

{
  programs.bash.enable = true;
  programs.fish.enable = true;

  home.sessionVariables = {
    EDITOR = "nvim";
  };
}
