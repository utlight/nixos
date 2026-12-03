{...}: {
  flake.modules.nixos.base = {...}: {
    services.xserver.xkb = {
      layout = "us";
    };

    services.keyd = {
      enable = true;
      keyboards.default = {
        ids = ["*"];
        settings = {
          main = {
            capslock = "overload(capslock, esc)";
          };
          "capslock" = {
            "y" = "@";
            "u" = "{";
            "i" = "+";
            "o" = "=";
            "p" = "}";
            "h" = "_";
            "j" = "^";
            "k" = "&";
            "l" = "*";
            ";" = "$";
            "n" = "-";
            "m" = "!";
            "," = "%";
            "." = "#";
            "/" = "|";
          };
        };
      };
    };
  };
}
