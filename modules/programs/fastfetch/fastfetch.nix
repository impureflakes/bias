{ self, inputs, ... }:
{
  flake.homeModules.fastfetch = { pkgs, lib, config, ... }:
  let
    hex = color: lib.toUpper (lib.removePrefix "#" color);
  in {
    programs.fastfetch = {
      enable = true;
      settings = {
        "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";
        logo = {
          type = "auto";
          source = "~/bias/modules/programs/fastfetch/assets/yunah.webp";
          height = 20;
          width = 30;
          padding = {
            top = 1;
            left = 2;
          };
        };
        display = {
          separator = "  ";
          disableLinewrap = true;
        };
        modules = [
          "break"
          "break"
          {
            type = "custom";
            format = "{##${hex config.theme.palette.onSurfaceVariant}}╭─ {##${hex config.theme.palette.primary}}⋆｡°✩ system";
          }
          {
            type = "os";
            key = "{##${hex config.theme.palette.onSurfaceVariant}}│  {##${hex config.theme.palette.primary}}  {#}";
          }
          {
            type = "kernel";
            key = "{##${hex config.theme.palette.onSurfaceVariant}}│  {##${hex config.theme.palette.primary}}  {#}";
          }
          {
            type = "packages";
            key = "{##${hex config.theme.palette.onSurfaceVariant}}│  {##${hex config.theme.palette.primary}}󰏖  {#}";
            format = "{nix-all} nix, {flatpak-all} flatpak";
          }
          {
            type = "wm";
            key = "{##${hex config.theme.palette.onSurfaceVariant}}│  {##${hex config.theme.palette.primary}}󰨇  {#}";
          }
          {
            type = "terminal";
            key = "{##${hex config.theme.palette.onSurfaceVariant}}│  {##${hex config.theme.palette.primary}}  {#}";
          }
          {
            type = "shell";
            key = "{##${hex config.theme.palette.onSurfaceVariant}}│  {##${hex config.theme.palette.primary}}  {#}";
          }
          {
            type = "localip";
            key = "{##${hex config.theme.palette.onSurfaceVariant}}│  {##${hex config.theme.palette.primary}}󰌗  {#}";
          }
          {
            type = "custom";
            format = "{##${hex config.theme.palette.onSurfaceVariant}}╰─";
          }
          "break"
          {
            type = "custom";
            format = "{##${hex config.theme.palette.onSurfaceVariant}}╭─ {##${hex config.theme.palette.secondary}}⋆｡°✩ hardware";
          }
          {
            type = "host";
            key = "{##${hex config.theme.palette.onSurfaceVariant}}│  {##${hex config.theme.palette.secondary}}  {#}";
          }
          {
            type = "gpu";
            key = "{##${hex config.theme.palette.onSurfaceVariant}}│  {##${hex config.theme.palette.secondary}}  {#}";
          }
          {
            type = "display";
            key = "{##${hex config.theme.palette.onSurfaceVariant}}│  {##${hex config.theme.palette.secondary}}󰍹  {#}";
          }
          {
            type = "memory";
            key = "{##${hex config.theme.palette.onSurfaceVariant}}│  {##${hex config.theme.palette.secondary}}  {#}";
          }
          {
            type = "disk";
            key = "{##${hex config.theme.palette.onSurfaceVariant}}│  {##${hex config.theme.palette.secondary}}󱛟  {#}";
          }
          {
            type = "custom";
            format = "{##${hex config.theme.palette.onSurfaceVariant}}╰─";
          }
          "break"
        ];
      };
    };
  };
}
