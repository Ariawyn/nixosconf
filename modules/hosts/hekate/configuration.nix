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

    networking.hostName = "hekate";

    # hardware
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    services.logind.settings.Login.HandlePowerKey = "ignore";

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
