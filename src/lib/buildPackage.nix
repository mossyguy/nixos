{ inputs, ... }:

{
  args ? {},
  system ? null,
  pkgs ? (inputs.nixpkgs.legacyPackages.${assert system != null; system})
}:

drv: pkgs.callPackage drv args
