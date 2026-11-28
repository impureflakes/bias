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
              background_opacity = 0.88;
              shadow = true;

              margin_edge = 10;
              margin_ends = 24;
              radius = 16;
              radius_top_left = 16;
              radius_top_right = 16;
              radius_bottom_left = 16;
              radius_bottom_right = 16;
              concave_edge_corners = false;
              border = "#FFFFFF33";
              border_width = 1;
              padding = 14;
              widget_spacing = 8;
              scale = 1.0;
              font_scale = 1.4286;
              font_weight = 700;
              font_family = config.theme.font.uiFont;
              hover_highlight = false;
              capsule = false;
              compositor_blur = true;
              color = "primary";

              start = [
                "meow-ws"
                "meow-window"
              ];
              center = [ "meow-clock" ];
              end = [
                "cpu"
                "mem"
                "net"
                "vol"
                "volume"
                "tray"
                "notifications"
                "keyboard_layout"
                "meow-vis"
                "meow-media"
              ];
              monitor = {
                dp1 = {
                  match = "DP-1";
                  thickness = builtins.floor (32 * bar4kScale);
                  scale = bar4kScale;
                  widget_spacing = builtins.floor (8 * bar4kScale);
                  radius = builtins.floor (16 * bar4kScale);
                  margin_edge = builtins.floor (10 * bar4kScale);
                  margin_ends = builtins.floor (24 * bar4kScale);
                  padding = builtins.floor (14 * bar4kScale);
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
              style = "minimal";
              show_labels = true;
              label_source = "id";
              focused_color = "primary";
              occupied_color = "secondary";
              empty_color = "on_surface_variant";
            };
            meow-window = {
              type = "active_window";
              display = "text_only";
              max_length = 600;
              title_scroll = "none";
              color = "secondary";
            };
            meow-clock = {
              type = "clock";
              format = "{:%Y-%m-%d} {:%H:%M:%S}";
              tooltip_format = "{:%A, %d %B %Y}";
              font_weight = 700;
              color = "primary";
            };
            cpu = {
              type = "sysmon";
              stat = "cpu_usage";
              custom_label = "CPU";
              show_glyph = false;
              visualization = "none";
              show_value = true;
              label_show_units = true;
              color = "primary";
            };
            mem = {
              type = "sysmon";
              stat = "ram_pct";
              custom_label = "MEM";
              show_glyph = false;
              visualization = "none";
              show_value = true;
              label_show_units = true;
              color = "secondary";
            };
            net = {
              type = "sysmon";
              stat = "net_rx";
              custom_label = "NET";
              show_glyph = false;
              visualization = "none";
              show_value = true;
              label_show_units = true;
              color = "primary";
            };
            vol = {
              type = "text";
              text = "VOL";
              color = "primary";
            };
            volume = {
              show_glyph = false;
              color = "secondary";
            };
            keyboard_layout = {
              show_glyph = false;
              show_label = true;
              display = "short";
              color = "secondary";
            };
            meow-vis = {
              type = "audio_visualizer";
              width = 40;
              bands = 12;
              mirrored = true;
              centered = true;
              color_1 = "primary";
              color_2 = "secondary";
            };
            meow-media = {
              type = "media";
              artist_first = true;
              art_size = 18;
              hide_album_art = true;
              max_length = 260;
              title_scroll = "on_hover";
              hide_when_no_media = true;
              color = "secondary";
            };
          };
        };
      };
    };
}
