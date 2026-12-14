{
  description = "Home Assistant custom component: AIS Vessel Tracker";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      # pkgs.home-assistant-custom-components.ais_vessel_tracker
      overlays.default = final: prev: {
        home-assistant-custom-components = prev.home-assistant-custom-components // {
          ais_vessel_tracker = final.callPackage ./nix/package.nix { };
        };
      };

      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          ais_vessel_tracker = pkgs.callPackage ./nix/package.nix { };
          default = self.packages.${system}.ais_vessel_tracker;
        }
      );

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt);
    };
}
