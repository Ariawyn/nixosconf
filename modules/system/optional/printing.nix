{...}: {
  flake.nixosModules.printing = {pkgs, ...}: {
    services.printing = {
      enable = true;
      drivers = with pkgs; [
        gutenprint
      ];
    };
  };
}
