{
  pkgs,
  floorp,
  zen,
  ...
}:
{
  # Enable Catppuccin theming for Firefox
  catppuccin.floorp.enable = true;

  home.packages = [
    floorp.packages.${pkgs.stdenv.hostPlatform.system}.default
    zen.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
