{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # -- core
    disko = {
      url = "github:nix-community/disko/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    preservation.url = "github:nix-community/preservation";

    # -- user
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # -- apps
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixcord = {
      url = "github:4evy/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    pear-desktop = {
      url = "github:h-banii/pear-desktop-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    quadra = {
      url = "github:QuadraHQ/Quadra";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # -- packages
    chaotic = {
      url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
  };

  outputs = inputs @ {nixpkgs, ...}: let
    # -- config
    system = "x86_64-linux";
    stateVersion = "26.11";
    lib = nixpkgs.lib;

    # -- hosts discovery
    hosts = builtins.attrNames (lib.filterAttrs (_: type: type == "directory") (builtins.readDir ./nixos/hosts));

    # -- modules
    nixosModules = with inputs; [
      chaotic.nixosModules.nyx-overlay
      disko.nixosModules.disko
      lanzaboote.nixosModules.lanzaboote
      preservation.nixosModules.default
      home-manager.nixosModules.home-manager
    ];

    # -- home manager modules
    homeManagerModules = with inputs; [
      nix-index-database.homeModules.default
      pear-desktop.homeManagerModules.default
      nixcord.homeModules.nixcord
    ];
  in {
    # -- builders
    nixosConfigurations = lib.genAttrs hosts (hostname: let
      hostDir = ./nixos/hosts + "/${hostname}";
    in
      lib.nixosSystem {
        inherit system;
        # -- host values are real options now, so only the system-side data is passed
        specialArgs = {inherit stateVersion;};
        modules =
          nixosModules
          ++ [
            ./nixos/default.nix
            hostDir
            {
              networking.hostName = hostname;
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "hm-bak";
                extraSpecialArgs = {inherit inputs;};
                sharedModules = homeManagerModules;
              };
            }
          ];
      });

    formatter.${system} = nixpkgs.legacyPackages.${system}.alejandra;
  };
}
