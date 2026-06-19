{ ... }:
{
  # Every bundle is gated behind its own `myBundles.<name>.enable` flag, so
  # importing them all is free — nothing activates until a host opts in
  # (see hosts/*.nix). This mirrors the old "pick which Brewfiles to run" model.
  imports = [
    ./essentials.nix
    ./quickstart.nix
    ./cloud.nix
    ./quicklook.nix
  ];
}
