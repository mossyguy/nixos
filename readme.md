# lib.haumea
A __functor wrapper around `lib.haumea.loader` and `lib.haumea.transformer`
made to reduce boilerplate.
```nix
{ systems, src, key ? "per-system" }: {
  loader = (inputs: file: ...);
  transformer = (cursor: value: ...);
}
```

## lib.haumea.loader
A haumea loader that recursively wraps all nodes below `key` with
a `system` parameter.
```nix
{ systems, src, key ? "per-system" }: (inputs: file: ...)
```

## lib.haumea.transformer
A haumea transformer that replaces `key` with each `system` and unwraps
all nodes below it with a `system` parameter.
```nix
{ systems, key ? "per-system" }: (cursor: value: ...)
```

# lib.buildPackage
A simple callPackage wrapper taking either `system` and evaluating
`self.inputs.nixpkgs.legacyPackages.${system}` or an already evaluated `pkgs` instance.
```nix
{ args ? {}, pkgs, system }: drv
```
