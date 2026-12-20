{...}: {
  flake.nixosModules.graphics = {...}: {
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    services.xserver.enable = true;
  };
}
