{
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;

    extraConfig.pipewire."91-null-audio-sink" = {
      "context.objects" = [
        {
          factory = "adapter";
          args = {
            "factory.name" = "support.null-audio-sink";
            "priority.session" = 1;
            "node.name" = "virtual-sink";
            "node.description" = "Virtual Sink";
            "media.class" = "Audio/Sink";
            "audio.position" = [ "FL" "FR" ];
          };
        }
      ];
    };
  };
}
