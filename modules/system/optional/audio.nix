{...}: {
  flake.nixosModules.audio = {...}: {
    # Sound via pipewire (ALSA + PulseAudio compatibility)
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    # JACK apps (e.g. Ardour, Carla): uncomment, then launch them with `pw-jack <app>`.
    # Replaces the deprecated services.pipewire.jack.enable.
    # environment.systemPackages = [pkgs.pipewire.jack];
  };
}
