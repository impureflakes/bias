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
    let
      # Scripted bar widget: shows the 1-minute load average.
      loadScript = pkgs.writeText "noctalia-load.lua" ''
        local label = barWidget.getConfig("label", "")

        function update()
          local code, out = noctalia.runSync("cat /proc/loadavg")
          local load = code == 0 and out and out:match("^(%S+)")
          barWidget.setText(label .. (load or "n/a"))
        end

        barWidget.setUpdateInterval(3000)
        update()
      '';
    in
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
              background_opacity = 1.0;
              shadow = false;

              margin_edge = 0;
              margin_ends = 0;
              radius = 0;
              radius_top_left = 0;
              radius_top_right = 0;
              radius_bottom_left = 0;
              radius_bottom_right = 0;
              concave_edge_corners = false;
              border_width = 0;
              padding = 6;
              widget_spacing = 6;
              scale = 1.0;
              font_scale = 1.35;
              font_weight = 400;
              font_family = config.theme.font.uiFont;
              hover_highlight = false;
              capsule = false;
              capsule_thickness = 1.0;
              capsule_fill = "surface_container";
              capsule_opacity = 0.85;
              capsule_padding = 10;
              compositor_blur = false;
              color = "on_surface";

              start = [ "meow-ws" ];
              center = [ ];
              end = [
                "meow-media"
                "stats-temp"
                "stats-mem"
                "stats-cpu"
                "stats-load"
                "stats-disk"
                "volume"
                "weather"
                "meow-clock"
                "tray"
                # "mic"
                # "bluetooth"
                # "notifications"
                # "session"
              ];

              monitor = {
                aorus = {
                  match = "FO32U2";
                  thickness = builtins.floor (32 * bar4kScale);
                  scale = bar4kScale;
                  widget_spacing = builtins.floor (6 * bar4kScale);
                  radius = 0;
                  margin_edge = 0;
                  margin_ends = 0;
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
            corner_radius_scale = 0.0;
            date_format = "{:%A}, {:/%d/%m/%Y}";
            font_family = config.theme.font.uiFont;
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
              scale = 1.8;
              font_scale = 0.8;
              pill_scale = 1.0;
              active_pill_size = 1.0;
              inactive_pill_size = 1.0;
              capsule_radius = 0;
              focused_color = "primary_container";
              occupied_color = "surface_container";
              empty_color = "surface_container";
              hide_when_empty = true;
            };
            meow-media = {
              type = "media";
              custom_label = "| ";
              icon_color = "on_surface_variant";
              color = "on_surface_variant";
              capsule = false;
              artist_first = false;
              hide_album_art = true;
              hide_artist = true;
              show_progress = false;
              min_length = 0;
              max_length = 200;
              title_scroll = "none";
              hide_when_no_media = true;
            };
            stats-cpu = {
              type = "sysmon";
              stat = "cpu_usage";
              custom_label = "| Claude Usage Limit:";
              icon_color = "on_surface_variant";
              color = "on_surface";
              show_glyph = false;
              visualization = "none";
              label_min_width = 38;
            };
            stats-temp = {
              type = "sysmon";
              stat = "cpu_temp";
              custom_label = "| Microwave:";
              icon_color = "on_surface_variant";
              color = "on_surface";
              show_glyph = false;
              visualization = "none";
              label_min_width = 48;
            };
            stats-mem = {
              type = "sysmon";
              stat = "ram_used";
              custom_label = "| Sam Altman:";
              icon_color = "on_surface_variant";
              color = "on_surface";
              show_glyph = false;
              visualization = "none";
              label_min_width = 76;
            };
            stats-disk = {
              type = "sysmon";
              stat = "disk_used";
              path = "/";
              custom_label = "| Hentai:";
              icon_color = "on_surface_variant";
              color = "on_surface";
              show_glyph = false;
              visualization = "none";
              label_min_width = 38;
            };
            stats-load = {
              type = "scripted";
              script = "${loadScript}";
              label = "| Load: ";
              color = "on_surface";
            };
            volume = {
              custom_label = "| Vol:";
              icon_color = "on_surface_variant";
              color = "on_surface";
              show_glyph = false;
              show_label = true;
            };
            weather = {
              type = "weather";
              custom_label = "| Weather:";
              icon_color = "on_surface_variant";
              color = "on_surface";
              show_glyph = false;
              show_condition = false;
              show_temperature = true;
            };
            meow-clock = {
              type = "clock";
              custom_label = "|";
              icon_color = "on_surface_variant";
              color = "on_surface";
              format = "{:%Y-%m-%d %H:%M:%S}";
              tooltip_format = "{:%A, %d %B %Y}";
            };
            tray = {
              drawer = true;
              color = "on_surface_variant";
            };
            mic = {
              type = "volume";
              device = "input";
              show_glyph = true;
              show_label = false;
              hide_when_inactive = true;
              color = "on_surface_variant";
            };
            bluetooth = {
              show_label = false;
              hide_when_adapter_off = true;
              color = "on_surface_variant";
            };
            notifications = {
              color = "on_surface";
            };
            session = {
              color = "on_surface";
            };
          };
        };
      };
    };
}
