{
  lib,
  src ? null,
  systems,
  key ? "per-system",
  additionalTransformers ? []
}:

let
  inherit (builtins) elem;
  inherit (lib)
    splitString
    removePrefix
    recursiveUpdate
    optionalAttrs
    mapAttrsRecursive
    genAttrs;
in

{
  loader = assert src != null; inputs: file: 
    if elem key (splitString "/" (removePrefix (toString src) (toString file))) 
      then system: import file (inputs // { inherit system; })
      else import file inputs;

  transformer = [(
    _: value: recursiveUpdate
      (removeAttrs value [ key ])
      (optionalAttrs (value ? ${key}) (
        genAttrs systems (system:
          mapAttrsRecursive (_: fn: fn system) value.${key}
        )
      ))
  )] ++ additionalTransformers;
}
