{ self, inputs, ... }: {
    flake.nixosConfigurations.hekate = inputs.nixpkgs.lib.nixosSystem {
	modules = [
            self.nixosModules.hekateConfiguration
        ];
    };
}
