{self, ...}: {
  flake.nixosModules.asteriaConfiguration = {lib, ...}: {
    imports = with self.nixosModules; [
      core
    ];

    # Networking
    networking.hostName = "asteria";

    # Necessary as part of skipping hardware config
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  };
}
