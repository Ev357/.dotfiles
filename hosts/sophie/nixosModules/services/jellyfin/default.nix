{
  lib,
  config,
  pkgs,
  ...
}: {
  config = lib.mkIf config.services.jellyfin.enable {
    services.jellyfin = {
      group = "media";
      hardwareAcceleration = {
        enable = true;
        type = "vaapi";
        device = "/dev/dri/renderD128";
      };
    };

    # DLNA
    networking.firewall.allowedUDPPorts = [
      1900
    ];

    systemd.services.jellyfin = {
      wantedBy = lib.mkForce [];
    };

    systemd.services.stop-jellyfin = {
      description = "Stop Jellyfin at 17:00";
      serviceConfig = {
        Type = "oneshot";
        ExecStart = "${pkgs.systemd}/bin/systemctl stop jellyfin.service";
      };
    };

    systemd.timers.start-jellyfin = {
      description = "Start Jellyfin at 15:00";
      wantedBy = ["timers.target"];
      timerConfig = {
        OnCalendar = "*-*-* 15:00:00";
        Unit = "jellyfin.service";
        Persistent = true;
      };
    };

    systemd.timers.stop-jellyfin = {
      description = "Stop Jellyfin at 17:00";
      wantedBy = ["timers.target"];
      timerConfig = {
        OnCalendar = "*-*-* 17:00:00";
        Unit = "stop-jellyfin.service";
        Persistent = false;
      };
    };
  };
}
