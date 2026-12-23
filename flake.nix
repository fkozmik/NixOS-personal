{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, nixpkgs-unstable }:
    let
      unstableOverlay = final: prev: {
        jetbrains = prev.jetbrains // {
          idea = (import nixpkgs-unstable {
            system = final.system;
            config.allowUnfree = true;
          }).jetbrains.idea;
        };
      };

      mkSystem = { name, system ? "x86_64-linux" }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [ ./machines/${name} ];
          specialArgs = { inherit unstableOverlay; };
        };

      machineNames = [
        "Beaufort"
        "Fondue"
        "Raclette"
        "Tartiflette"
        "NixMac" ## Non cheese related so down you go...
      ];
    in {
      nixosConfigurations = nixpkgs.lib.genAttrs machineNames
        (name: mkSystem { inherit name; });
    };
}
