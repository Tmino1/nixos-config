{ config, pkgs, ... }:

{
  home.username = "weaver";
  home.homeDirectory = "/home/weaver";

  programs.home-manager.enable = true;

  # Example: add a package
  home.packages = with pkgs; [
    neofetch
  ];
}

