{inputs, ...}: {
  flake.modules.nixos.base = {pkgs, ...}: {
    imports = [inputs.noctalia.nixosModules.default];

    nix.settings = {
      extra-substituters = ["https://noctalia.cachix.org"];
      extra-trusted-public-keys = ["noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="];
    };

    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true;
      systemd.enable = true;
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
