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

        ${lib.getExe pkgs.starship} init fish | source
      '';

      shellAliases = let
        flakePath = "~/Nix/";
      in {
        ls = "${lib.getExe pkgs.lsd} -l";

        v = lib.getExe self'.packages.neovim;
        vim = lib.getExe self'.packages.neovim;

        cat = lib.getExe pkgs.bat;

        conf = "nvim ${flakePath}";

        rebuild = "sudo nixos-rebuild switch --flake ${flakePath}";
        update = "sudo nix flake update --flake ${flakePath}";
        upgrade = "sudo nixos-rebuild switch --upgrade --flake ${flakePath}";
        cleanup = "sudo nix-collect-garbage -d";
      };
    };
  };
}
