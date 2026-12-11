{...}: {
  flake.nixosModules.utils = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      eza
      bat
      btop
    ];

    programs.nh = {
      enable = true;
      clean.enable = true;
      clean.extraArgs = "--keep-since 4d --keep 3";
      flake = "/home/aria/Nix";
    };
  };
}
