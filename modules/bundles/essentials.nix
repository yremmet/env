{ config, lib, pkgs, ... }:
let
  cfg = config.myBundles.essentials;
in
{
  # Former mac/bundles/Essentials/Brewfile.
  options.myBundles.essentials.enable =
    lib.mkEnableOption "Essentials bundle (CLI tools, security/utility GUI apps, App Store apps)";

  config = lib.mkIf cfg.enable {
    # Formulae -> Nix. Dropped: base64 + libtool (macOS ships its own; the Nix
    # libtool is GNU `glibtool` and behaves differently) and asdf (runtimes are
    # Nix now, see modules/runtimes.nix).
    environment.systemPackages = with pkgs; [
      podman
      eza
      git
      highlight
      httpie
      wget
    ];

    # thefuck was removed from nixpkgs (unmaintained, broken on Python 3.12+),
    # so it can no longer come from Nix. Keep it as a brew to preserve the `fuck`
    # command and the oh-my-zsh `thefuck` plugin. (Alternative: switch to the
    # maintained `pay-respects`, which would mean editing .zshrc.)
    homebrew.brews = [ "thefuck" ];

    # GUI apps stay as Homebrew casks (signing / system-extensions / vendor
    # installers that Nix cannot deliver on macOS).
    homebrew.casks = [
      "firefox"
      "keka"
      "gpg-suite"
      "arq"
      "bartender"
      "little-snitch"
      "oversight"
      "aldente"
      "iterm2"
      "1password"
      "alfred"
    ];

    # Mac App Store apps (only declarative path is mas; requires App Store login).
    homebrew.masApps = {
      "1Blocker" = 1107421413;
      "Magnet" = 441258766;
      "AutoMute" = 1118136179;
      "ForkLift" = 412448059;
    };
  };
}
