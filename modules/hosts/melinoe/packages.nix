{self, ...}: {
  flake.nixosModules.melinoePackages = {pkgs, ...}: {
    imports = with self.nixosModules; [
      fastfetch
      claude-code
      nvim
      jellyfin-server
    ];

    environment.systemPackages = with pkgs; [
      gedit
      thunar
      thunar-volman
      yazi
      vlc
      pavucontrol
      qbittorrent
      godot
      discord
      steam
      obsidian
      wdisplays
    ];

    programs.firefox.enable = true;

    services.mullvad-vpn.enable = true;

    services.power-profiles-daemon.enable = true;

    services.upower.enable = true;
  };
}
