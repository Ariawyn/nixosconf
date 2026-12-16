{inputs, ...}: {
  perSystem = {
    pkgs,
    lib,
    self',
    ...
  }: {
    packages.fish = inputs.wrapper-modules.wrappers.fish.wrap {
      inherit pkgs;
      configFile.content = ''
        set fish_greeting
        fish_vi_key_bindings

        set -gx STARSHIP_CONFIG ${self'.packages.starship}/starship.toml
        ${lib.getExe self'.packages.starship} init fish | source
      '';

      shellAliases = let
        flakePath = "~/Nix/";
      in {
        ls = "${lib.getExe pkgs.lsd} -l";

        v = lib.getExe self'.packages.neovim;
        vim = lib.getExe self'.packages.neovim;

        cat = lib.getExe self'.packages.bat;

        conf = "nvim ${flakePath}";

        rebuild = "nh os switch ${flakePath}";
        update = "nh os switch ${flakePath} --update";
        cleanup = "nh clean all --ask";
      };
    };
  };
}
