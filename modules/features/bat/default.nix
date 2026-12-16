{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.bat = inputs.wrapper-modules.wrappers.bat.wrap {
      inherit pkgs;
      settings = {
        theme = "Catppuccin Mocha";
      };
    };
  };
}
