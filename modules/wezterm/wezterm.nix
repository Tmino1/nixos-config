{ config, pkgs, lib, ...}:

{
  programs.wezterm = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;
  };

  home.packages = with pkgs; [
    pkgs.nerd-fonts.jetbrains-mono
  ];

  programs.fish = {
    enable = true;
    # Optional fish configuration
    shellAliases = {
      #ls = "eza";
      #cat = "bat";
    };
    interactiveShellInit = ''
      set fish_greeting # Disable greeting
    '';
  };

  xdg.configFile."wezterm" = {
    source = ./.; # ./ refers to the current directory (modules/wezterm/)
    recursive = true;
  };
}
