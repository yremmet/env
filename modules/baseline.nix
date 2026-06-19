{ pkgs, ... }:
{
  # Shared macOS baseline imported by every host. Bundle modules add their own
  # packages/casks on top, gated by myBundles.*.enable in hosts/*.nix.
  imports = [
    ./bundles
    ./system-defaults.nix
    ./fonts.nix
    ./homebrew.nix
    ./runtimes.nix
    ./login-items.nix
  ];

  # The only package the original flake installed. Everything else now comes
  # from the bundle / runtime modules.
  environment.systemPackages = [ pkgs.neovim ];

  # Flakes + the new CLI.
  nix.settings.experimental-features = "nix-command flakes";

  # Wire /etc/zshrc and /etc/shells for the Nix store paths. The user's own
  # ~/.zshrc (managed by home-manager) still runs afterwards.
  programs.zsh.enable = true;

  # Replaces `export LANG` in the old .zshrc and the `languagesetup` call.
  environment.variables.LANG = "de_DE.UTF-8";

  # Used for backwards compatibility — read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 6;

  nixpkgs.hostPlatform = "aarch64-darwin";

  # VS Code, the remote-ssh extension and 1Password are unfree. home-manager
  # inherits this via useGlobalPkgs (set in flake.nix).
  nixpkgs.config.allowUnfree = true;
}
