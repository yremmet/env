{ ... }:
{
  # Was envs/evoila: TYPE=macOS, BUNDLES="Quickstart Essentials", no HOSTNAME,
  # no LOCKMESSAGE. The asdf runtime list and the CODE (VS Code) extension list
  # are identical across the macOS profiles, so they live in modules/runtimes.nix
  # and home/home.nix rather than per host.
  myBundles.essentials.enable = true;
  myBundles.quickstart.enable = true;

  # evoila set no HOSTNAME — leave macOS's hostname untouched (do not set a
  # shared default in baseline, or it would override evoila machines).
}
