{self, ...}: {
  flake.nixosModules.hekateConfiguration = {pkgs, ...}: {
    imports = with self.nixosModules; [
      hekateHardware
      hekatePackages
      desktop
    ];

    # stupid keyboard sends power and sleep events spuriously so this is the fix
    services.logind.settings.Login = {
      HandleSuspendKey = "ignore";
      HandleSuspendKeyLongPress = "ignore";
      HandleHibernateKey = "ignore";
      HandleHibernateKeyLongPress = "ignore";
    };
    services.udev.extraRules = ''
      SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="ASUSTeK ROG FALCHION System Control", ENV{LIBINPUT_IGNORE_DEVICE}="1", TAG-="power-switch"
    '';

    networking.hostName = "hekate";

    # hardware driverss
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    services.xserver.enable = true;
    services.xserver.videoDrivers = ["amdgpu"];

    # monitors
    wrappers.niri.settings.outputs."PNP(AOC) Q27G2WG4 0x0000BF48" = {
      mode = "2560x1440@143.912";
    };

    # display manager
    services.displayManager.autoLogin = {
      enable = true;
      user = "aria";
    };
    services.displayManager.sddm = {
      enable = true;
      wayland.enable = true;
    };
  };
}
