{ self, inputs, ... }: {
    flake.nixosModules.hekateHardware = { config, lib, pkgs, modulesPath, ... }: {
        imports = [ 
            (modulesPath + "/installer/scan/not-detected.nix")
        ];

        boot.initrd.availableKernelModules = [ "nvme" "ahci" "xhci_pci" "usbhid" "usb_storage" "sd_mod" ];
        boot.initrd.kernelModules = [ ];
        boot.kernelModules = [ "kvm-amd" ];
        boot.extraModulePackages = [ ];

        fileSystems."/" = {   
            device = "/dev/disk/by-uuid/2e27b375-57d5-43fe-abdb-ad8f23f3fd1f";
            fsType = "ext4";
        };

        fileSystems."/boot" = {   
            device = "/dev/disk/by-uuid/978A-B546";
            fsType = "vfat";
            options = [ "fmask=0077" "dmask=0077" ];
        };

        swapDevices = [ 
            { device = "/dev/disk/by-uuid/84cfbf8f-7496-4c41-88ce-4034ae6413b5"; }
        ];

        nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
        hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  };
}
