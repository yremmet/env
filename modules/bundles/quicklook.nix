{ config, lib, ... }:
let
  cfg = config.myBundles.quicklook;
in
{
  # Former mac/bundles/Quicklook/Brewfile. Dormant: no current host enables it.
  # These are Quick Look generator plugins — they install into the macOS Quick
  # Look directory via the cask mechanism and have no Nix equivalent, so they
  # stay as casks.
  options.myBundles.quicklook.enable =
    lib.mkEnableOption "Quicklook bundle (Quick Look preview plugins)";

  config = lib.mkIf cfg.enable {
    homebrew.casks = [
      "qlcolorcode"
      "qlimagesize"
      "qlmarkdown"
      "qlprettypatch"
      "qlstephen"
      "qlvideo"
      "quicklook-csv"
      "quicklook-json"
      "quicklookase"
    ];
  };
}
