{ root, system, ... }: 

root.lib.buildPackage { inherit system; } ./package.nix
