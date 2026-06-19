{ ... }:
{
  # Declarative Homebrew. The brew prefix itself is installed/adopted by
  # nix-homebrew (wired in flake.nix); this module only turns the nix-darwin
  # integration on and sets activation behaviour. The actual casks / mas apps /
  # taps / brews are contributed by the bundle modules (modules/bundles/*).
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = true;
      upgrade = true;

      # Start at "none" for the first migration so the first `switch` does not
      # uninstall anything. Once the cask/mas/brew lists are confirmed complete,
      # flip to "zap" to make Homebrew fully convergent (removes anything not
      # declared here). See the plan's rollout section.
      cleanup = "none";
    };
  };
}
