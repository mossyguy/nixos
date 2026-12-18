{ flake, inputs, ... }:

let
  inherit (builtins) elemAt;
  per-system = import "${flake}/per-system.nix";
  p-args = args: args // { inherit (inputs.nixpkgs) lib; };
in

{
  loader = args: (per-system (p-args args)).loader; 
  transformer = args: elemAt (per-system (p-args args)).transformer 0; 

  __functor = self: args: {
    loader = self.loader args;
    transformer = self.transformer args;
  };
}

