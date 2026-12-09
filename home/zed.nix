{ pkgs, ... }:
{
  programs.zed-editor = {
    enable = true;

    extensions = [
      "nix"
      "markdown"
      "latex"
    ];

    userSettings = {
      theme = {
        mode = "system";
        dark = "Catppuccin Mocha";
        #light = "Catppuccin Latte";
      };

      hour_format = "hour24";
      vim_mode = false;
      base_keymap = "VSCode";

      ui_font_size = 16;
      buffer_font_size = 16;

      show_whitespaces = "selection";

      terminal = {
        dock = "bottom";
        shell = "system";
        working_directory = "current_project_directory";
      };

      assistant = {
        enabled = true;
        version = "2";
      };
    };
  };
}
