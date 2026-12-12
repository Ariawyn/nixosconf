{
  moduleWithSystem,
  self,
  ...
}: {
  flake.nixosModules.desktop = moduleWithSystem ({pkgs, ...}: let
    modules = with self.nixosModules; [
      core
      audio
      bluetooth
      niri
    ];
  in {
    imports = modules;
  });
}
