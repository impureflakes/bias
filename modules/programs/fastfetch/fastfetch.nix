{ self, inputs, ... }:
{
  flake.homeModules.fastfetch = { pkgs, lib, ... }: {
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
            format = "{##A6B1C6}╭─ {##A8C0EE}⋆｡°✩ system";
          }
          {
            type = "os";
            key = "{##A6B1C6}│  {##A8C0EE}  {#}";
          }
          {
            type = "kernel";
            key = "{##A6B1C6}│  {##A8C0EE}  {#}";
          }
          {
            type = "packages";
            key = "{##A6B1C6}│  {##A8C0EE}󰏖  {#}";
            format = "{nix-all} nix, {flatpak-all} flatpak";
          }
          {
            type = "wm";
            key = "{##A6B1C6}│  {##A8C0EE}󰨇  {#}";
          }
          {
            type = "terminal";
            key = "{##A6B1C6}│  {##A8C0EE}  {#}";
          }
          {
            type = "shell";
            key = "{##A6B1C6}│  {##A8C0EE}  {#}";
          }
          {
            type = "localip";
            key = "{##A6B1C6}│  {##A8C0EE}󰌗  {#}";
          }
          {
            type = "custom";
            format = "{##A6B1C6}╰─";
          }
          "break"
          {
            type = "custom";
            format = "{##A6B1C6}╭─ {##7FBF9B}⋆｡°✩ hardware";
          }
          {
            type = "host";
            key = "{##A6B1C6}│  {##7FBF9B}  {#}";
          }
          {
            type = "gpu";
            key = "{##A6B1C6}│  {##7FBF9B}  {#}";
          }
          {
            type = "display";
            key = "{##A6B1C6}│  {##7FBF9B}󰍹  {#}";
          }
          {
            type = "memory";
            key = "{##A6B1C6}│  {##7FBF9B}  {#}";
          }
          {
            type = "disk";
            key = "{##A6B1C6}│  {##7FBF9B}󱛟  {#}";
          }
          {
            type = "custom";
            format = "{##A6B1C6}╰─";
          }
          "break"
        ];
      };
    };
  };
}
