{ pkgs-unstable, ... }:
{
  # Enable Catppuccin theming for Firefox
  catppuccin.floorp.enable = true;

  home.packages = [
    #pkgs-unstable.floorp-bin
  ];
}
