{inputs, ...}: {
  flake.modules.homeManager.base = {...}: {
    imports = [inputs.zen-browser.homeModules.twilight];

    programs.zen-browser = {
      enable = true;
      setAsDefaultBrowser = true;
      extraPrefs = ''defaultPref("widget.use-xdg-desktop-portal.file-picker", 1);'';
    };
  };
}
