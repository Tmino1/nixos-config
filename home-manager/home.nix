{ config, pkgs, ... }:

{
  home.username = "weaver";
  home.homeDirectory = "/home/weaver";

  programs.home-manager.enable = true;
  home.stateVersion = "25.05";
 
  # Example: add a package
  home.packages = with pkgs; [
    neofetch
  ];
}

