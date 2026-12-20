{
  moduleWithSystem,
  self,
  ...
}: {
  flake.nixosModules.development = moduleWithSystem ({pkgs, ...}: let
    modules = with self.nixosModules; [
      nvim
      claude-code
    ];
  in {
    imports = modules;
    environment.systemPackages = with pkgs; [
      godot
      obsidian
    ];
  });
}
