{...}: {
  flake.nixosModules.jellyfin-server = {...}: {
    services.jellyfin = {
      enable = true;
      # TCP 8096/8920, UDP 1900/7359 (client auto-discovery)
      openFirewall = true;
    };

    # mDNS so other machines on the LAN can reach this host as <hostname>.local
    services.avahi = {
      enable = true;
      nssmdns4 = true;
      # UDP 5353
      openFirewall = true;
      settings.publish = {
        disable-publishing = false;
        disable-user-service-publishing = false;
        publish-addresses = true;
      };
    };
  };
}
