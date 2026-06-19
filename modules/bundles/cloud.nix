{ config, lib, pkgs, ... }:
let
  cfg = config.myBundles.cloud;
in
{
  # Former mac/bundles/Cloud/Brewfile. Dormant: no current host enables it.
  options.myBundles.cloud.enable =
    lib.mkEnableOption "Cloud bundle (Kubernetes / Cloud Foundry / MinIO tooling)";

  config = lib.mkIf cfg.enable {
    # In nixpkgs.
    environment.systemPackages = with pkgs; [
      kubectl       # was kubernetes-cli
      wrk
      minio-client  # provides `mc`; was minio/stable/mc
    ];

    # Third-party Cloud Foundry taps. credhub-cli and spruce are not in nixpkgs;
    # bosh-cli / cf-cli exist (`bosh-cli`, `cloudfoundry-cli`) but lag the CF tap,
    # so they stay as brews here for version parity. Move them to nix if the
    # nixpkgs versions are acceptable.
    homebrew.taps = [
      "cloudfoundry/tap"
      "starkandwayne/cf"
    ];
    homebrew.brews = [
      "cloudfoundry/tap/bosh-cli"
      "cloudfoundry/tap/cf-cli"
      "cloudfoundry/tap/credhub-cli"
      "starkandwayne/cf/spruce"
    ];
  };
}
