{self, ...}: {
  flake.nixosModules.nvidia = {config, ...}: {
    imports = [self.nixosModules.graphics];

    services.xserver.videoDrivers = ["nvidia"];

    hardware.nvidia = {
      modesetting.enable = true;
      open = true;
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.stable;
    };
  };
}
