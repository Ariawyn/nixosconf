{self, ...}: {
  flake.nixosModules.hekateConfiguration = {pkgs, ...}: {
    imports = with self.nixosModules; [
      hekateHardware
      hekatePackages

      amdgpu

      desktop
    ];

    networking.hostName = "hekate";

    # monitors
    wrappers.niri.settings.outputs."PNP(AOC) Q27G2WG4 0x0000BF48" = {
      mode = "2560x1440@143.912";
    };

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
  };
}
