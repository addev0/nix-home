{
    description = "Home Manager configuration of addev";

    inputs = {
# Specify the source of Home Manager and Nixpkgs.
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        neovim-nightly-overlay.url = "github:nix-community/neovim-nightly-overlay";
    };

    outputs =
    { self, nixpkgs, home-manager, ... }@inputs:
    let
        system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    in
    {
        homeConfigurations = {
            "addev@rzwarch" = home-manager.lib.homeManagerConfiguration {
                inherit pkgs;

# Optionally use extraSpecialArgs
# to pass through arguments to home.nix
                extraSpecialArgs = { inherit inputs; };

# Specify your home configuration modules here, for example,
# the path to your home.nix.
                modules = [ ./home.nix ];

            };
        };
    };
}
