{ config, lib, pkgs, ... }:

{
  stylix = {
    enable = true;
    image = ./walls/abandoned.jpg;
    polarity = "dark";
    cursor.package = pkgs.bibata-cursors;
  };
}

