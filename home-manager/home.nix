{ config, pkgs, stylix, ... }:

{
  imports = [
    stylix.homeManagerModules.stylix
  ];

  home.username = "weaver";
  home.homeDirectory = "/home/weaver";

  programs.home-manager.enable = true;
  home.stateVersion = "25.05";
  
  # Stylix
  stylix = {
    enable = true;
  };

  # Example: add a package
  home.packages = with pkgs; [
    neofetch
  ];
}

