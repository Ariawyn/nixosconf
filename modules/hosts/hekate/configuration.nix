{self, ...}: {
  flake.nixosModules.hekateConfiguration = {pkgs, ...}: {
    imports = with self.nixosModules; [
      hekateHardware
      hekatePackages
      desktop
    ];

    systemd.services.powerkey-logger = {
      description = "Log which device sends power/sleep keys";
      wantedBy = ["multi-user.target"];
      path = with pkgs; [libinput gnugrep];
      script = ''
        libinput debug-events --show-keycodes 2>&1 \
          | grep --line-buffered -E "DEVICE_ADDED|KEY_POWER|KEY_SLEEP"
      '';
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

    networking.hostName = "hekate";

    # hardware
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    services.xserver.enable = true;
    services.xserver.videoDrivers = ["amdgpu"];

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
