{self, ...}: {
  flake.nixosModules.melinoePackages = {pkgs, ...}: {
    imports = with self.nixosModules; [
      fastfetch
      claude-code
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

    services.jellyfin = {
      enable = true;
      openFirewall = true;
    };

    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
      publish = {
        enable = true;
        userServices = true;
      };
    };

    networking.firewall = {
      enable = true;
      allowedTCPPorts = [8010 8096];
      allowedUDPPortRanges = [
        {
          from = 32768;
          to = 60999;
        }
      ];
    };

    programs.firefox.enable = true;

    services.mullvad-vpn.enable = true;

    services.power-profiles-daemon.enable = true;

    services.upower.enable = true;
  };
}
