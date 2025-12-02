{ lib, config, pkgs, ... }:

{
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal
      xdg-desktop-portal-gnome
    ];
    config = {
      niri.default = "gnome";
      common.default = "gnome";
      obs.default = "gnome";
    };
  };

  programs.niri = {
    #enable = true;
    package = pkgs.niri;  # Add this line
    
    # ... rest of your niri configuration ...
    settings = {
      outputs."eDP-1".scale = 2.0;
      prefer-no-csd = true;
      
      spawn-at-startup = [
        { command = ["swaybg" "-i" "${./walls/abandoned.jpg}"]; }
	{ command = ["xwayland-satellite"]; }
	{ command = ["wezterm"]; }
      ];

      binds = {
        # Applications
        "Mod+Return".action.spawn = ["wezterm"];
        "Mod+D".action.spawn = ["rofi" "-show" "drun" "-show-icons"];
      
        # Window management
        "Mod+Q".action.close-window = {};
        "Mod+F".action.fullscreen-window = {};
        "Mod+M".action.maximize-column = {};
        "Mod+C".action.center-column = {};
      
        # Focus (vim keys)
        "Mod+H".action.focus-column-left = {};
        "Mod+J".action.focus-window-down = {};
        "Mod+K".action.focus-window-up = {};
        "Mod+L".action.focus-column-right = {};
      
        # Focus (arrow keys)
        "Mod+Left".action.focus-column-left = {};
        "Mod+Down".action.focus-window-down = {};
        "Mod+Up".action.focus-window-up = {};
        "Mod+Right".action.focus-column-right = {};
      
        # Move windows
        "Mod+Ctrl+H".action.move-column-left = {};
        "Mod+Ctrl+J".action.move-window-down = {};
        "Mod+Ctrl+K".action.move-window-up = {};
        "Mod+Ctrl+L".action.move-column-right = {};
      
        "Mod+Ctrl+Left".action.move-column-left = {};
        "Mod+Ctrl+Down".action.move-window-down = {};
        "Mod+Ctrl+Up".action.move-window-up = {};
        "Mod+Ctrl+Right".action.move-column-right = {};
      
        # Focus monitors
        "Mod+Shift+Left".action.focus-monitor-left = {};
        "Mod+Shift+Down".action.focus-monitor-down = {};
        "Mod+Shift+Up".action.focus-monitor-up = {};
        "Mod+Shift+Right".action.focus-monitor-right = {};
      
        # Move to monitors
        "Mod+Shift+Ctrl+Left".action.move-column-to-monitor-left = {};
        "Mod+Shift+Ctrl+Down".action.move-column-to-monitor-down = {};
        "Mod+Shift+Ctrl+Up".action.move-column-to-monitor-up = {};
        "Mod+Shift+Ctrl+Right".action.move-column-to-monitor-right = {};
      
        # Column operations
        "Mod+BracketLeft".action.consume-window-into-column = {};
        "Mod+BracketRight".action.expel-window-from-column = {};
      
        # Workspaces 1-9
        "Mod+1".action.focus-workspace = 1;
        "Mod+2".action.focus-workspace = 2;
        "Mod+3".action.focus-workspace = 3;
        "Mod+4".action.focus-workspace = 4;
        "Mod+5".action.focus-workspace = 5;
        "Mod+6".action.focus-workspace = 6;
        "Mod+7".action.focus-workspace = 7;
        "Mod+8".action.focus-workspace = 8;
        "Mod+9".action.focus-workspace = 9;
      
        # Move to workspaces 1-9
        "Mod+Shift+1".action.move-column-to-workspace = 1;
        "Mod+Shift+2".action.move-column-to-workspace = 2;
        "Mod+Shift+3".action.move-column-to-workspace = 3;
        "Mod+Shift+4".action.move-column-to-workspace = 4;
        "Mod+Shift+5".action.move-column-to-workspace = 5;
        "Mod+Shift+6".action.move-column-to-workspace = 6;
        "Mod+Shift+7".action.move-column-to-workspace = 7;
        "Mod+Shift+8".action.move-column-to-workspace = 8;
        "Mod+Shift+9".action.move-column-to-workspace = 9;
      
        # Workspace navigation
        "Mod+Page_Down".action.focus-workspace-down = {};
        "Mod+Page_Up".action.focus-workspace-up = {};
      
        # Screenshots
        "Mod+Print".action.screenshot = {};
        "Print".action.screenshot-screen = {};
        "Alt+Print".action.screenshot-window = {};
      
        # Media keys
        "XF86AudioRaiseVolume" = {
          action.spawn = ["wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "0.1+"];
          allow-when-locked = true;
        };
        "XF86AudioLowerVolume" = {
          action.spawn = ["wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "0.1-"];
          allow-when-locked = true;
        };
        "XF86AudioMute" = {
          action.spawn = ["wpctl" "set-mute" "@DEFAULT_AUDIO_SINK@" "toggle"];
          allow-when-locked = true;
        };
        "XF86MonBrightnessUp" = {
          action.spawn = ["brightnessctl" "set" "10%+"];
          allow-when-locked = true;
        };
        "XF86MonBrightnessDown" = {
          action.spawn = ["brightnessctl" "set" "10%-"];
          allow-when-locked = true;
        };
      
        # System
        "Mod+Shift+E".action.quit = {};
        #"Mod+Shift+C".action.reload-config = {};
        "Mod+Shift+Slash".action.show-hotkey-overlay = {};
      
        # Lock screen (requires swaylock)
        # "Mod+Shift+L" = {
        #   action.spawn = ["swaylock"];
        #   allow-inhibiting = false;
        # };
      };
    };
  };
}


