{ self, inputs, ... }: {
  flake.homeModules.starship = { pkgs, lib, config, ... }:
  let
    primary = lib.removePrefix "#" config.theme.palette.primary;
  in {
    programs.starship = {
      enable = true;
      enableFishIntegration = true;
      settings = {
        format = "[╭](dimmed white)[─](dimmed white)[ $username](bold #${primary})[ in](dimmed white) [$directory](white)$git_branch$git_status\n[╰─❯](dimmed white) ";
        username = {
          format = "[$user]($style)";
          show_always = true;
          style_user = "bold #${primary}";
        };
        directory = {
          format = "[ ](#${primary})[$path](#${primary})";
          truncation_length = 3;
          truncate_to_repo = true;
          style = "";
        };
        git_branch = {
          format = " [[ ](#${primary} bold)$branch](#${primary})";
          symbol = "";
        };
        git_status = {
          format = "[ $all_status$ahead_behind](#${primary})";
          conflicted = "=";
          ahead = "⇡\${count}";
          behind = "⇣\${count}";
          diverged = "⇕⇡\${ahead_count}⇣\${behind_count}";
          up_to_date = " 󰄬 ";
          untracked = " ?\${count} ";
          stashed = " 󰏖 ";
          modified = " !\${count} ";
          staged = " +\${count} ";
          renamed = " »\${count} ";
          deleted = " 󰅖\${count} ";
        };
        character = {
          success_symbol = "";
          error_symbol = "";
        };
      };
    };
  };
}
