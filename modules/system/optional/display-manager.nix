{...}: {
  flake.nixosModules.displayManager = {...}: {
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
