{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    haumea.url = "github:nix-community/haumea";
    haumea.inputs.nixpkgs.follows = "nixpkgs";

    src = {
      url = "./src";
      flake = false;
    };
  };

  outputs = args: args.haumea.lib.load {
    inputs = {
      inputs = removeAttrs args [ "self" ];
      flake = args.self;
      assets = ./assets;
    };
    inherit (args) src;

    inherit (import ./per-system.nix {
      inherit (args.nixpkgs) lib;
      inherit (args) src;

      additionalTransformers = [(
        c: v: if v ? default
          then v.default
          else v
      )];

      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
    }) loader transformer;
  };
}
