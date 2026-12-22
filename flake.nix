{
  description = "Dbuturu's NixOS Configuration";

  # Binary cache configuration for CUDA packages
  nixConfig = {
    extra-substituters = [
      "https://cache.nixos-cuda.org"
    ];
    extra-trusted-public-keys = [
      "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
    ];
  };

  inputs = {
    # Stable release branch for reliable system packages
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    # Unstable branch for latest packages (Firefox, development tools, etc.)
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs"; # Use same nixpkgs version for consistency
    };

    antigravity.url = "github:Hy4ri/antigravity-flake";
    catppuccin.url = "github:catppuccin/nix";
    clinecli.url = "github:celesrenata/clinecli-flakes";
    dwsim.url = "github:dbuturu/dwsim-nixos-flake";
    floorp.url = "github:Floorp-Projects/Floorp-Nix";
    nixvim.url = "github:dbuturu/nixvim";
    ollama-flake.url = "github:dbuturu/ollama-nixos-flake";
    terax-ai.url = "github:dbuturu/terax-ai";
    zen.url = "github:dbuturu/zen-browser-nixos-flake";
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      catppuccin,
      ...
    }@inputs:
    let
      theme = import ./hosts/nixos/theme/theme.nix;
      system = "x86_64-linux";

      # Import unstable packages with unfree software enabled
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true; # Allow proprietary software like Steam, Discord, etc.
      };
    in
    {
      nixosConfigurations = {
        "nixos" = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = {
            inherit
              inputs
              pkgs-unstable
              theme
              catppuccin
              ;
          }; # Pass variables to all modules
          modules = [
            ./hosts/nixos/configuration.nix # System-level configuration
            home-manager.nixosModules.home-manager # User environment management
            catppuccin.nixosModules.catppuccin # Catppuccin theming support
          ];
        };
      };
    };
}
