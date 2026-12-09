{
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.claude-code = moduleWithSystem ({self', ...}: {
    environment.systemPackages = with self'.packages; [
      claude-code
    ];
  });
  perSystem = {pkgs, ...}: {
    packages.claude-code = inputs.wrapper-modules.wrappers.claude-code.wrap {
      inherit pkgs;
      settings = {
        includeCoAuthoredBy = false;
        permissions = {
          deny = [
            "Bash(sudo:*)"
            "Basd(rm -rf:*)"
          ];
        };
      };
    };
  };
}
