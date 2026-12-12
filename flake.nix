# Written by `dartvel build linux --format nix`; rebuilt with every release.
{
  description = "Dartvel command line";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "aarch64-linux" "x86_64-linux" ];
      # dartvel is under a source-available licence that Nix counts as
      # unfree. Allowed here for this one package, so building it needs no
      # global allowUnfree.
      packagesFor = system: import nixpkgs {
        inherit system;
        config.allowUnfreePredicate = pkg: nixpkgs.lib.getName pkg == "dartvel";
      };
      forAll = f: nixpkgs.lib.genAttrs systems (system: f (packagesFor system));
    in {
      packages = forAll (pkgs: {
        "dartvel" = pkgs.callPackage ./default.nix { };
        default = pkgs.callPackage ./default.nix { };
      });

      overlays.default = final: prev: {
        "dartvel" = final.callPackage ./default.nix { };
      };
    };
}
