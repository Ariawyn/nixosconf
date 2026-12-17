{self, ...}: {
  flake.nixosModules.hekatePackages = {pkgs, ...}: {
    nixpkgs.config.allowUnfree = true;
    imports = with self.nixosModules; [
      fastfetch
      claude-code
      nvim
      kitty
    ];

    environment.systemPackages = with pkgs; [
      gedit
      thunar
      thunar-volman
      gvfs
      yazi
      vlc
      pavucontrol
      qbittorrent
      godot
      discord
      obsidian
      btop
      snapshot
      goxlr-utility
    ];
    programs.firefox.enable = true;

    services.mullvad-vpn.enable = true;
    services.mullvad-vpn.gui.enable = true;

    services.goxlr-utility.enable = true;

    programs._1password.enable = true;
    programs._1password-gui = {
      enable = true;
      polkitPolicyOwners = ["aria"];
    };

    services.power-profiles-daemon.enable = true;
    services.gvfs.enable = true;

    services.upower.enable = true;

    programs.steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
    };
  };
}
