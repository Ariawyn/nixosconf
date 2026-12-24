{self, ...}: {
  flake.nixosModules.melinoeConfiguration = {pkgs, ...}: {
    imports = with self.nixosModules; [
      melinoeHardware
      melinoePackages

      nvidia
      amdgpu

      desktop
      development
    ];

    networking.hostName = "melinoe";

    # PRIME (machine-specific bus IDs)
    hardware.nvidia.prime = {
      sync.enable = true;
      amdgpuBusId = "PCI:4:0:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };
}
