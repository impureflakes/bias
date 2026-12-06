{ self, inputs, ... }:
let
  bar4kScale = 1.2375;
in
{
  flake.homeModules.noctaliav5 =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    {
      imports = [ inputs.noctalia.homeModules.default ];
      programs.noctalia = {
        enable = true;
        customPalettes = {
          bluehour = builtins.fromJSON (builtins.readFile ../../icons-fonts-themes/bluehour.json);
          rosehour = builtins.fromJSON (builtins.readFile ../../icons-fonts-themes/rosehour.json);
          yunah = builtins.fromJSON (builtins.readFile ./yunah.json);
          ls = builtins.fromJSON (builtins.readFile ./ls.json);
          meow = builtins.fromJSON (builtins.readFile ./meow.json);
        };
        settings = {

          plugins = {
            enabled = [ "noctalia/bongocat" ];
          };

          shell.launcher = {
            compact = true;
            show_settings_button = false;
            show_navigation_labels = false;
            category_icons_only = true;
            default_view = "all";
            width = 680;
          };

          theme = {
            mode = "dark";
            pure_black_dark = true;
            source = "custom";
            custom_palette = "rosehour";
            community_palette = "Vesper";
            builtin = "Kanagawa";
            templates = {
              builtin_ids = [
                "btop"
                "gtk3"
                "gtk4"
                "kitty"
                "luciole"
                "qt"
              ];
              community_ids = [ "opencode" ];
            };
          };

          wallpaper = {
            enabled = true;
            directory = "~/Pictures/autowallpapers/";
            automation = {
              enabled = true;
              interval_seconds = 1200;
            };
          };

          bar = {
            order = [
              "meow"
            ];
            meow = {
              position = "top";
              thickness = 32;
              layer = "top";
              reserve_space = true;
              background_opacity = 0.0;
              shadow = false;

              margin_edge = 6;
              margin_ends = 6;
              radius = 16;
              radius_top_left = 16;
              radius_top_right = 16;
              radius_bottom_left = 16;
              radius_bottom_right = 16;
              concave_edge_corners = false;
              border_width = 0;
              padding = 0;
              widget_spacing = 8;
              scale = 1.0;
              font_scale = 1.35;
              font_weight = 700;
              font_family = config.theme.font.uiFont;
              hover_highlight = false;
              capsule = false;
              capsule_thickness = 1.0;
              capsule_fill = "surface_container";
              capsule_opacity = 0.85;
              capsule_padding = 10;
              compositor_blur = false;
              color = "on_surface";

              start = [ "group:left" ];
              center = [
                "group:center"
                "meow-media"
              ];
              end = [ "group:status" ];

              capsule_group = [
                {
                  id = "left";
                  members = [
                    "meow-ws"
                    "meow-window"
                    "bongocat"
                  ];
                  fill = "surface_container";
                  opacity = 0.85;
                  padding = 10;
                  foreground = "on_surface";
                }
                {
                  id = "center";
                  members = [
                    "meow-clock"
                    "weather"
                  ];
                  fill = "surface_container";
                  opacity = 0.85;
                  padding = 10;
                  foreground = "on_surface";
                }
                {
                  id = "status";
                  members = [
                    "tray"
                    "keyboard_layout"
                    "mic"
                    "volume"
                    "bluetooth"
                    "notifications"
                    "session"
                  ];
                  fill = "surface_container";
                  opacity = 0.85;
                  padding = 10;
                  foreground = "on_surface";
                }
              ];

              monitor = {
                aorus = {
                  match = "FO32U2";
                  thickness = builtins.floor (32 * bar4kScale);
                  scale = bar4kScale;
                  widget_spacing = builtins.floor (8 * bar4kScale);
                  radius = builtins.floor (16 * bar4kScale);
                  margin_edge = builtins.floor (6 * bar4kScale);
                  margin_ends = builtins.floor (6 * bar4kScale);
                };
              };
            };
          };

          desktop_widgets = {
            enabled = false;
          };

          keybinds = {
            left = [ "Ctrl+h" ];
            down = [ "Ctrl+j" ];
            up = [ "Ctrl+k" ];
            right = [ "Ctrl+l" ];
          };

          notification = {
            background_opacity = 0.90;
            offset_x = 10.0;
            offset_y = 10.0;
            scale = 0.75;
          };

          osd = {
            background_opacity = 0.90;
            scale = 0.75;
          };

          shell = {
            launch_apps_as_systemd_services = true;
            clipboard_auto_paste = "off";
            clipboard_history_max_entries = 100;
            corner_radius_scale = 0.55;
            date_format = "{:%A}, {:/%d/%m/%Y}";
            font_family = config.theme.font.uiFontMedium;
            greeter_sync.auto_sync = true;
            lang = "en";
            polkit_agent = true;
            umbriel_overview_type_to_launch_enabled = true;
            umbriel_overview_close_on_launch_enabled = true;
            settings_show_advanced = true;
            show_location = false;
            panel = {
              transparency_mode = "solid";
              control_center_placement = "floating";
              wallpaper_placement = "floating";
            };
          };

          accessibility = {
            ui_scale = 1.5;
          };

          weather = {
            enabled = true;
          };

          location = {
            address = "Uhersky Brod, Czech Republic"; # i dont actually live here
          };
          widget = {
            meow-ws = {
              type = "workspaces";
              style = "regular";
              show_labels = true;
              label_source = "id";
              focused_color = "primary";
              occupied_color = "surface_container";
              empty_color = "surface_container";
              capsule_radius = 13;
              pill_scale = 1.0;
              active_pill_size = 2.2;
              inactive_pill_size = 1.0;
              font_scale = 1.18;
            };
            meow-window = {
              type = "active_window";
              display = "text_only";
              max_length = 600;
              title_scroll = "none";
              color = "on_surface_variant";
            };
            meow-clock = {
              type = "clock";
              format = "{:%a %d/%m} · {:%H:%M}";
              tooltip_format = "{:%A, %d %B %Y}";
              color = "on_surface";
            };
            weather = {
              type = "weather";
              show_condition = false;
              show_temperature = true;
              color = "on_surface";
            };
            volume = {
              show_glyph = true;
              show_label = false;
              color = "on_surface";
            };
            mic = {
              type = "volume";
              device = "input";
              show_glyph = true;
              show_label = false;
              color = "on_surface";
            };
            keyboard_layout = {
              show_glyph = true;
              show_label = false;
              color = "on_surface";
            };
            bluetooth = {
              show_label = false;
              color = "on_surface";
            };
            tray = {
              drawer = true;
            };
            bongocat = {
              type = "noctalia/bongocat:cat";
              audio_spectrum = true;
            };
            meow-media = {
              type = "media";
              capsule = true;
              artist_first = true;
              art_size = 18;
              hide_album_art = false;
              hide_artist = true;
              show_progress = true;
              max_length = 260;
              title_scroll = "on_hover";
              hide_when_no_media = true;
              color = "on_surface";
            };
          };
        };
      };
    };
}
