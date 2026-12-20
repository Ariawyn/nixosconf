{self, ...}: {
  flake.nixosModules.amdgpu = {...}: {
    imports = [self.nixosModules.graphics];

    services.xserver.videoDrivers = ["amdgpu"];
  };
}
