{
  description = "B3n00n's NixOS: Hyprland, Quickshell, one palette for everything";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    claude-code-nix = {
      url = "github:sadjow/claude-code-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.systems.follows = "claude-code-nix/systems";
    };
  };

  outputs = { nixpkgs, home-manager, ... }@inputs:
    let
      vars = (nixpkgs.lib.evalModules { modules = [ ./variables.nix ]; }).config;
      args = { inherit inputs vars; };
    in
    {
      nixosConfigurations.${vars.hostname} = nixpkgs.lib.nixosSystem {
        specialArgs = args;

        modules = [
          ./configuration.nix

          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs        = true;
              useUserPackages      = true;
              backupFileExtension  = "hm-backup";
              extraSpecialArgs     = args;
              users.${vars.user.username} = import ./home/home.nix;
            };
          }
        ];
      };
    };
}
