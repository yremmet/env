{ pkgs, ... }:
let
  # Matches asdf's `java openjdk-17` (Adoptium/Temurin build).
  jdk = pkgs.temurin-bin-17;
in
{
  # Replaces the asdf-managed global toolchain. The old install script ran
  # `asdf install <lang> latest` for elixir/golang/erlang/maven/nodejs and
  # pinned Java to openjdk-17. These are now reproducible Nix packages pinned by
  # flake.lock. asdf itself is dropped entirely.
  #
  # Per-project version pinning (.tool-versions) is no longer available out of
  # the box — reach for `nix develop` / direnv per project if you need it.
  environment.systemPackages = with pkgs; [
    elixir
    go
    erlang
    maven
    nodejs
    jdk
  ];

  # Replaces asdf's set-java-home.zsh (sourced from the old .zshrc).
  # jdk.home is nixpkgs' authoritative JAVA_HOME; coerce the path to a string.
  environment.variables.JAVA_HOME = "${jdk.home}";
}
