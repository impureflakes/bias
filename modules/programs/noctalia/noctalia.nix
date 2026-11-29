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
        settings = {

          theme = {
            mode = "dark";
            pure_black_dark = true;
            source = "custom";
            custom_palette = "meow";
            community_palette = "Vesper";
            builtin = "Kanagawa";
            templates = {
              builtin_ids = [
                "btop"
                "gtk3"
                "gtk4"
                "kitty"
                "qt"
              ];
              community_ids = [ ];
            };
          };

          wallpaper = {
            enabled = true;
            default.path = "\~/bias/wallpapers/illit2.jpeg";
            directory = "\~/bias/wallpapers/";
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
              font_scale = 1.4286;
              font_weight = 700;
              font_family = config.theme.font.uiFont;
              hover_highlight = false;
              capsule = false;
              capsule_thickness = 1.0;
              capsule_fill = "surface_variant";
              capsule_opacity = 0.85;
              capsule_padding = 8;
              compositor_blur = false;
              color = "on_surface";

              start = [ "group:left" ];
              center = [
                "group:center"
                "group:media"
              ];
              end = [
                "group:stats"
                "group:status"
              ];

              capsule_group = [
                {
                  id = "left";
                  members = [
                    "meow-ws"
                    "meow-window"
                  ];
                  fill = "surface_variant";
                  opacity = 0.85;
                  padding = 8;
                  foreground = "on_surface";
                }
                {
                  id = "center";
                  members = [
                    "meow-clock"
                    "weather"
                  ];
                  fill = "surface_variant";
                  opacity = 0.85;
                  padding = 8;
                  foreground = "on_surface";
                }
                {
                  id = "media";
                  members = [
                    "meow-media"
                    "meow-vis"
                  ];
                  fill = "surface_variant";
                  opacity = 0.85;
                  padding = 8;
                  foreground = "on_surface";
                }
                {
                  id = "stats";
                  members = [
                    "cpu"
                    "mem"
                    "net"
                  ];
                  fill = "surface_variant";
                  opacity = 0.85;
                  padding = 8;
                  foreground = "on_surface";
                }
                {
                  id = "status";
                  members = [
                    "volume"
                    "mic"
                    "keyboard_layout"
                    "bluetooth"
                    "notifications"
                    "tray"
                  ];
                  fill = "surface_variant";
                  opacity = 0.85;
                  padding = 8;
                  foreground = "on_surface";
                }
              ];

              monitor = {
                dp1 = {
                  match = "DP-1";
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
            font_family = config.theme.font.uiFont;
            lang = "en";
            polkit_agent = true;
            settings_show_advanced = true;
            show_location = false;
            panel = {
              categories = false;
              placement = "centered";
              compact = false;
              sort_by_usage = false;
              show_icons = true;
            };
          };

          accessibility = {
            ui_scale = 1.5;
          };

          weather = {
            enable = true;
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
              focused_color = "secondary";
              occupied_color = "surface_variant";
              empty_color = "surface_variant";
              capsule_radius = 12;
              pill_scale = 1.5;
              active_pill_size = 1.0;
              inactive_pill_size = 1.0;
              font_scale = 1.2727;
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
              font_weight = 700;
              color = "on_surface";
            };
            weather = {
              type = "weather";
              show_condition = false;
              show_temperature = true;
              color = "on_surface";
            };
            cpu = {
              type = "sysmon";
              stat = "cpu_usage";
              custom_label = "CPU";
              show_glyph = false;
              visualization = "none";
              show_value = true;
              label_show_units = true;
              color = "on_surface_variant";
            };
            mem = {
              type = "sysmon";
              stat = "ram_pct";
              custom_label = "MEM";
              show_glyph = false;
              visualization = "none";
              show_value = true;
              label_show_units = true;
              color = "on_surface_variant";
            };
            net = {
              type = "sysmon";
              stat = "net_rx";
              custom_label = "NET";
              show_glyph = false;
              visualization = "none";
              show_value = true;
              label_show_units = true;
              color = "on_surface_variant";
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
            meow-vis = {
              type = "audio_visualizer";
              width = 40;
              bands = 12;
              mirrored = true;
              centered = true;
              color_1 = "on_surface";
              color_2 = "on_surface_variant";
            };
            meow-media = {
              type = "media";
              artist_first = true;
              art_size = 18;
              hide_album_art = false;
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
