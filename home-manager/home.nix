{ config, pkgs, lib, ... }:

{
  home.username = "weaver";
  home.homeDirectory = "/home/weaver"; 
  

  home.activation.removeBackups = lib.hm.dag.entryBefore ["checkLinkTargets"] ''
    rm -f ~/.gtkrc-2.0.backup
  '';


  programs.home-manager = {
    enable = true;
  };
  home.stateVersion = "25.05";

  imports = [
    ../modules/niri.nix
    ../modules/wezterm/wezterm.nix
    # ... any other imports
  ];


  # Example: add a package
  home.packages = with pkgs; [
    niri
    rofi-wayland
    xwayland-satellite
    swaybg
  ];
}

