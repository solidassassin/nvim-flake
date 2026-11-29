{
  description = "A Nixvim configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    nixvim.url = "github:nix-community/nixvim";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs =
    { nixvim, flake-parts, ... }@inputs:
    let
      allowUnfreePlugins = pkg: builtins.elem (inputs.nixpkgs.lib.getName pkg) [
        "barbar.nvim"
      ];
      mkModule = nixvimModule: {
        imports = [ nixvimModule ];
        programs.nixvim = {
          imports = [ ./config ];
          nixpkgs.config.allowUnfreePredicate = allowUnfreePlugins;
        };
      };
    in
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      flake = {
        homeModules.default = mkModule nixvim.homeModules.nixvim;
        nixosModules.default = mkModule nixvim.nixosModules.nixvim;
        darwinModules.default = mkModule nixvim.darwinModules.nixvim;
      };

      perSystem =
        { system, ... }:
        let
          pkgs = import inputs.nixpkgs {
            inherit system;
            config = {
              allowUnfreePredicate = allowUnfreePlugins;
            };
          };
          nixvimLib = nixvim.lib.${system};
          nixvim' = nixvim.legacyPackages.${system};
          nixvimModule = {
            inherit pkgs;
            module = import ./config;
            extraSpecialArgs = {
              # inherit (inputs) foo;
            };
          };
          nvim = nixvim'.makeNixvimWithModule nixvimModule;
        in
        {
          checks = {
            default = nixvimLib.check.mkTestDerivationFromNixvimModule nixvimModule;
          };

          packages = {
            default = nvim;
          };
        };
    };
}
