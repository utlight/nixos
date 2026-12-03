{inputs, ...}: {
  flake.modules.homeManager.base = {...}: {
    imports = [inputs.umbriel.homeModules.default];

    programs.umbriel = {
      enable = true;
      settings = {
        general = {
          show_cheatsheet = false;
        };
        input = {
          keyboard = {
            layout = "us,ua";
            options = "grp:alt_shift_toggle";
          };
          mouse.accel_profile = "flat";
          focus.follows_mouse = "sloppy";
          cursor = {
            theme = "Afterglow-Recolored-Original-joris4";
            size = 24;
            hide_when_typing = true;
          };
        };
        layout = {
          gap = 8;
          extent_presets = [1.0 0.5];
          scrolling = {
            default_extent_fraction = 1.0;
            center_underfull_strip = false;
          };
        };
        appearance.corner_radius = 16;
        output = {
          "eDP-2" = {
            mode = "1920x1200@60";
            scale = 1.10;
          };
        };
        events = {
          lid_close = "umbriel msg output-disable eDP-2";
          lid_open = "umbriel msg output-enable eDP-2";
        };
        window_rule = [
          {
            match.app_id = ["teams-for-linux"];
            default_output = "eDP-2";
          }
          {
            match.app_id = ["^steam$"];
            match.title = ["Friends List" "Recordings & Screenshots"];
            default_floating = true;
            default_floating_size = {
              width = 0.5;
              height = 0.7;
            };
          }
          {
            match.app_id = ["zen-twilight"];
            match.title = ["Library"];
            default_floating = true;
            default_floating_size = {
              width = 0.5;
              height = 0.7;
            };
          }
          {
            match.app_id = ["^dev[.]noctalia[.]UmbrielSharePicker$"];
            default_floating = true;
            default_floating_size = {
              width = 0.5;
              height = 0.7;
            };
          }
          {
            match.app_id = ["^steam_app_.*$" "wow.exe"];
            default_fullscreen = true;
            confine_pointer = true;
            vrr = "fullscreen";
            tearing = true;
          }
        ];
        keybinds = {
          "Mod+D" = {
            action = "spawn noctalia msg panel-toggle launcher";
            repeat = false;
          };
          "Mod+Q" = {
            action = "window-close";
            repeat = false;
          };
          "Mod+Shift+Q" = {
            action = "window-kill";
            repeat = false;
          };
          "Mod+E" = {
            action = "spawn ghostty";
            repeat = false;
          };
          "Mod+Y" = {
            action = "spawn ghostty -e yazi";
            repeat = false;
          };
          "Mod+V" = {
            action = "spawn noctalia msg panel-toggle clipboard";
            repeat = false;
          };
          "Mod+Escape" = {
            action = "spawn noctalia msg panel-toggle session";
            repeat = false;
          };
          "Mod+I" = {
            action = "spawn noctalia msg panel-toggle launcher /tm ";
            repeat = false;
          };
          "Mod+B" = {
            action = "spawn noctalia msg panel-toggle launcher /bw ";
            repeat = false;
          };
          "Mod+Shift+D" = {
            action = "spawn ghostty -e nvim -c \"Sqmeow\"";
            repeat = false;
          };
          "Print" = {
            action = "spawn noctalia msg screenshot-region";
            repeat = false;
          };
          "Shift+Print" = {
            action = "spawn noctalia msg screenshot-fullscreen";
            repeat = false;
          };
          "Mod+Print" = {
            action = "spawn toggle-recording";
            repeat = false;
          };

          "Mod+T" = "window-toggle-floating";
          "Mod+F" = "window-cycle-primary-extent";
          "Mod+Shift+F" = "window-toggle-fullscreen";
          "Mod+O" = "overview-toggle";

          "Mod+H" = "window-focus-left";
          "Mod+WheelUp" = "window-focus-left";
          "Mod+L" = "window-focus-right";
          "Mod+WheelDown" = "window-focus-right";
          "Mod+K" = "window-focus-up";
          "Mod+J" = "window-focus-down";

          "Mod+Ctrl+H" = "column-move-left";
          "Mod+Ctrl+L" = "column-move-right";

          "Mod+N" = "workspace-next";
          "Mod+P" = "workspace-previous";

          "Mod+Shift+H" = "output-focus-left";
          "Mod+Shift+L" = "output-focus-right";

          "Mod+Ctrl+Shift+H" = "column-move-to-output-left";
          "Mod+Ctrl+Shift+L" = "column-move-to-output-right";

          "Mod+Ctrl+Shift+N" = "window-move-or-workspace-down";
          "Mod+Ctrl+Shift+P" = "window-move-or-workspace-up";

          "XF86AudioRaiseVolume" = {
            action = "spawn noctalia msg volume-up";
            allow_when_locked = true;
          };
          "XF86AudioLowerVolume" = {
            action = "spawn noctalia msg volume-down";
            allow_when_locked = true;
          };
          "XF86AudioMute" = {
            action = "spawn noctalia msg volume-mute";
            allow_when_locked = true;
            repeat = false;
          };
          "XF86AudioPlay" = {
            action = "spawn noctalia msg media toggle";
            allow_when_locked = true;
            repeat = false;
          };
        };

        include.files = ["noctalia.toml"];
      };
    };
  };
}
