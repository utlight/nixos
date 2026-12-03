{inputs, ...}: {
  flake.modules.homeManager.base = {config, ...}: {
    imports = [inputs.noctalia.homeModules.default];

    programs.noctalia = {
      enable = true;

      settings = {
        bar.default = {
          border_width = 0.0;
          font_weight = 600;
          background_opacity = 0.7;
          border = "primary";
          font_family = "JetBrainsMono Nerd Font";
          scale = 1.1;
          margin_edge = 8;
          margin_ends = 8;
          start = ["launcher" "workspaces" "group:g1"];
          center = ["updates" "clock"];
          end = [
            "tray"
            "keyboard_layout"
            "clipboard"
            "notifications"
            "network"
            "bluetooth"
            "volume"
            "battery"
            "session"
          ];
          widget_spacing = 10;

          capsule_group = [
            {
              accordion = true;
              id = "g1";
              members = ["peak" "bar"];
              opacity = 0.0;
              padding = 0.0;
            }
          ];
        };

        widget = {
          clock.format = "{:%A, %d %B, %H:%M}";

          keyboard_layout = {
            hide_when_single_layout = true;
            show_glyph = false;
          };

          network.show_label = false;

          updates = {
            glyph = "snowflake";
            highlight_color = "primary";
            show_count = false;
            type = "dmopp/nixos-updates:updates";
          };

          clipboard.enabled = false;

          bar.type = "coder/deepseek_usage:bar";
          peak.type = "alpzy/deepseek-peak:peak";
        };

        control_center = {
          hidden_tabs = ["monitor"];

          shortcuts = [
            {type = "wifi";}
            {type = "caffeine";}
            {type = "notification";}
            {type = "power_profile";}
            {type = "lux/ideapad-conservation-mode:conservation-mode";}
          ];
        };

        calendar = {
          enabled = true;
          event_date_format = "%e %B";

          account.personal_icloud = {
            provider = "icloud";
            type = "caldav";
            username = "oleksandralekseiev@icloud.com";
          };
        };

        theme = {
          builtin = "Rosé Pine";
          mode = "dark";
          source = "builtin";
          wallpaper_scheme = "m3-content";

          templates.builtin_ids = ["ghostty" "niri" "umbriel"];
        };

        wallpaper.default.path = ../../dotfiles/wallpapers/pink_lake.png;

        notification = {
          follow_focused_output = true;
          layer = "overlay";
        };

        shell = {
          screen_corners.enabled = true;

          font_family = "JetBrainsMono Nerd Font";

          date_format = "%A, %d %B";
          niri_overview_type_to_launch_enabled = true;
          screen_time_enabled = true;

          launch_apps_as_systemd_services = true;

          screenshot = {
            confirm_region = true;
            annotate = true;
            skip_annotate_on_copy_save = true;
            directory = "${config.home.homeDirectory}/Pictures/Screenshots";
          };

          launcher = {
            categories = false;
            layout = "simple";
            compact = true;
          };

          panel = {
            clipboard_placement = "floating";
            launcher_placement = "floating";
            control_center_placement = "floating";
            wallpaper_placement = "floating";
            session_placement = "floating";
            open_near_click_clipboard = true;
            open_near_click_control_center = true;
            open_near_click_session = true;
          };

          session.actions = [
            {action = "lock";}
            {action = "logout";}
            {action = "reboot";}
            {
              action = "shutdown";
              variant = "destructive";
            }
          ];
        };

        plugins = {
          enabled = [
            "lux/ideapad-conservation-mode"
            "noctalia/bitwarden"
            "knyrps/nix-search"
            "noctalia/screen_recorder"
            "dunarand/tmux-provider"
            "dmopp/nixos-updates"
            "alpzy/deepseek-peak"
            "coder/deepseek_usage"
          ];

          source = [
            {
              name = "official";
              kind = "path";
              location = "${inputs.noctalia-plugins}";
              enabled = true;
            }
            {
              name = "community";
              kind = "path";
              location = "${inputs.noctalia-community-plugins}";
              enabled = true;
            }
          ];
        };

        plugin_settings = {
          "noctalia/screen_recorder".video_source = "focused";

          "dmopp/nixos-updates" = {
            check_flatpak = false;
            check_interval_hours = 12;
            details_placement = "floating";
            panel_placement = "floating";
            details_position = "auto";
            panel_position = "auto";
            flake_dir = "${config.home.homeDirectory}/nixos";
            update_command = "nh os build --update; echo; echo Press Enter to close...; read -r _";
          };

          "alpzy/deepseek-peak".panel_placement = "floating";
          "dunarand/tmux-provider".use_tmuxp = true;
        };

        location.auto_locate = true;

        bluetooth.connection_notifications = true;

        keybinds = {
          up = ["up" "ctrl+p"];
          down = ["down" "ctrl+n"];
          left = ["left" "ctrl+h"];
          right = ["right" "ctrl+l"];
          validate = ["Return" "ctrl+y"];
        };
      };
    };
  };
}
