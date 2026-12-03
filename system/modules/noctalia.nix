{inputs, ...}: {
  flake.modules.nixos.base = {pkgs, ...}: {
    imports = [inputs.noctalia.nixosModules.default inputs.umbriel.nixosModules.default];

    environment.systemPackages = [pkgs.afterglow-cursors-recolored];

    nix.settings = {
      extra-substituters = ["https://noctalia.cachix.org"];
      extra-trusted-public-keys = ["noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="];
    };

    programs.umbriel.enable = true;
    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true;
      systemd.enable = true;
    };

    xdg.portal = {
      extraPortals = [pkgs.xdg-desktop-portal-termfilechooser];
      config.umbriel = {
        default = ["umbriel" "gtk"];
        "org.freedesktop.impl.portal.FileChooser" = ["termfilechooser"];
      };
    };

    # Lets the conservation-mode plugin write the ideapad_acpi attribute as the user to avoid root permissions req.
    services.udev.extraRules = ''
      ACTION=="add|change", SUBSYSTEM=="platform", DRIVER=="ideapad_acpi", RUN+="${pkgs.coreutils}/bin/chgrp lenovoctl /sys%p/conservation_mode", RUN+="${pkgs.coreutils}/bin/chmod 664 /sys%p/conservation_mode"
    '';

    services.displayManager.noctalia-greeter = {
      enable = true;
      settings = {
        cursor = {
          theme = "Afterglow-Recolored-Original-joris4";
          size = 24;
        };
        appearance = {
          wallpaper = {
            path = ../../dotfiles/wallpapers/pink_lake.png;
            fill_mode = "fit";
          };
          scheme = "Rosé Pine";
          hide_logo = true;
        };
      };
    };
  };
}
