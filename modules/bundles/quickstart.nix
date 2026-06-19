{ config, lib, pkgs, ... }:
let
  cfg = config.myBundles.quickstart;
in
{
  # Former mac/bundles/Quickstart/Brewfile.
  options.myBundles.quickstart.enable =
    lib.mkEnableOption "Quickstart bundle (shell tooling + everyday GUI apps)";

  config = lib.mkIf cfg.enable {
    # zsh itself is enabled system-wide in modules/baseline.nix (programs.zsh).
    # VS Code + its extensions are managed by home-manager (home/home.nix), so
    # the visual-studio-code cask is gone. asdf dropped (see modules/runtimes.nix).
    # thefuck is gone from nixpkgs; it's provided as a brew by the Essentials
    # bundle (see modules/bundles/essentials.nix).
    environment.systemPackages = with pkgs; [
      eza
      starship
      zsh-completions
      zsh-syntax-highlighting
    ];

    homebrew.casks = [
      "iterm2"
      "1password"
      "alfred"
      "hammerspoon"
    ];
  };
}
