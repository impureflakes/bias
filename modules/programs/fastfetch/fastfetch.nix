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
            format = "{##9AA6BD}╭─ {##A8C0EE}⋆｡°✩ system";
          }
          {
            type = "os";
            key = "{##9AA6BD}│  {##A8C0EE}  {#}";
          }
          {
            type = "kernel";
            key = "{##9AA6BD}│  {##A8C0EE}  {#}";
          }
          {
            type = "packages";
            key = "{##9AA6BD}│  {##A8C0EE}󰏖  {#}";
            format = "{nix-all} nix, {flatpak-all} flatpak";
          }
          {
            type = "wm";
            key = "{##9AA6BD}│  {##A8C0EE}󰨇  {#}";
          }
          {
            type = "terminal";
            key = "{##9AA6BD}│  {##A8C0EE}  {#}";
          }
          {
            type = "shell";
            key = "{##9AA6BD}│  {##A8C0EE}  {#}";
          }
          {
            type = "localip";
            key = "{##9AA6BD}│  {##A8C0EE}󰌗  {#}";
          }
          {
            type = "custom";
            format = "{##9AA6BD}╰─";
          }
          "break"
          {
            type = "custom";
            format = "{##9AA6BD}╭─ {##7FBF9B}⋆｡°✩ hardware";
          }
          {
            type = "host";
            key = "{##9AA6BD}│  {##7FBF9B}  {#}";
          }
          {
            type = "gpu";
            key = "{##9AA6BD}│  {##7FBF9B}  {#}";
          }
          {
            type = "display";
            key = "{##9AA6BD}│  {##7FBF9B}󰍹  {#}";
          }
          {
            type = "memory";
            key = "{##9AA6BD}│  {##7FBF9B}  {#}";
          }
          {
            type = "disk";
            key = "{##9AA6BD}│  {##7FBF9B}󱛟  {#}";
          }
          {
            type = "custom";
            format = "{##9AA6BD}╰─";
          }
          "break"
        ];
      };
    };
  };
}
