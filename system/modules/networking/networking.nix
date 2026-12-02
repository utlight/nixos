{...}: {
  flake.modules.nixos.base = {...}: {
    networking.hostName = "nixos";
    networking.wireless.enable = true;

    networking.networkmanager.enable = true;
    networking.useNetworkd = true;

    services.softether = {
      enable = true;
      vpnclient.enable = true;
    };

    systemd.network.networks."50-softether" = {
      matchConfig.Name = "vpn_vpn";
      networkConfig.DHCP = "ipv4";
      routes =
        map (Destination: {
          inherit Destination;
          Gateway = "192.168.30.1";
        })
        (import ./_azure-routes.nix);
    };
  };
}
