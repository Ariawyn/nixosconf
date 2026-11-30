{
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.fastfetch = moduleWithSystem ({self', ...}: {
    environment.systemPackages = with self'.packages; [
      fastfetch
    ];
  });
  perSystem = {pkgs, ...}: {
    packages.fastfetch = inputs.wrapper-modules.wrappers.fastfetch.wrap {
      inherit pkgs;
      settings = builtins.fromJSON (builtins.readFile ./config.jsonc);
    };
  };
}
