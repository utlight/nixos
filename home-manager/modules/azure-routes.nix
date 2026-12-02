{
  flake.modules.homeManager.base = {
    config,
    lib,
    pkgs,
    ...
  }: let
    repo = "${config.home.homeDirectory}/nixos";

    refresh = pkgs.writeShellApplication {
      name = "azure-routes-refresh";
      runtimeInputs = [pkgs.python3 pkgs.alejandra pkgs.libnotify];
      text = ''
        status=0
        if python3 scripts/update-azure-routes.py --auto; then
          exit 0
        else
          status=$?
        fi

        if [ "$status" -eq 10 ]; then
          if alejandra system/modules/networking/_azure-routes.nix; then
            notify-send -u critical -a "Azure routes" \
              "Azure routes updated" \
              "Run: nh os switch" || true
            exit 0
          fi
          notify-send -u critical -a "Azure routes" \
            "Azure routes updated but formatting failed" \
            "Run alejandra manually." || true
          exit 1
        fi

        notify-send -u critical -a "Azure routes" \
          "Azure routes check failed" \
          "See: journalctl --user -u azure-routes-refresh.service" || true
        exit "$status"
      '';
    };
  in {
    systemd.user.services.azure-routes-refresh = {
      Unit = {
        Description = "Update Azure service-tag routes and notify";
        After = ["graphical-session.target"];
      };
      Service = {
        Type = "oneshot";
        WorkingDirectory = repo;
        ExecStart = lib.getExe refresh;
      };
    };

    systemd.user.timers.azure-routes-refresh = {
      Unit.Description = "Daily Azure service-tag route check";
      Timer = {
        OnCalendar = "*-*-* 12:00:00";
        Persistent = true;
        RandomizedDelaySec = "15m";
      };
      Install.WantedBy = ["timers.target"];
    };
  };
}
