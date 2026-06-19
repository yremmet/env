{ config, pkgs, inputs, ... }:
let
  user = "yremmet-zarotiadis";
  homeDir = "/Users/${user}";
  repo = "${homeDir}/env";
  # Symlink targets back to the live repo so the files stay editable in place
  # (matches the old `cp .zshrc` / `ln -s hammerspoon` workflow, but declarative).
  live = config.lib.file.mkOutOfStoreSymlink;
  marketplace = inputs.nix-vscode-extensions.extensions.${pkgs.stdenv.hostPlatform.system}.vscode-marketplace;
in
{
  home.username = user;
  home.homeDirectory = homeDir;
  home.stateVersion = "24.11";

  home.file = {
    # Dotfiles (replace the `cp`/`ln -s` steps in the old install script).
    ".zshrc".source = live "${repo}/dotfiles/.zshrc";
    ".tmux.conf".source = live "${repo}/dotfiles/.tmux.conf";
    ".config/starship.toml".source = live "${repo}/dotfiles/.config/starship.toml";
    ".config/nvim".source = live "${repo}/dotfiles/.config/nvim";
    ".hammerspoon".source = live "${repo}/mac/hammerspoon";

    # oh-my-zsh framework from Nix at a stable in-$HOME path (replaces the
    # `curl .../oh-my-zsh/install.sh` step). .zshrc points $ZSH here and uses a
    # writable $ZSH_CACHE_DIR since the store path is read-only.
    ".local/share/oh-my-zsh".source = "${pkgs.oh-my-zsh}/share/oh-my-zsh";
  };

  # VS Code + extensions, declaratively — replaces the `CODE` profile list and
  # the `code --install-extension` loop. Sourced from the full marketplace
  # mirror so Grafana.vscode-jsonnet and Yog.yog-plantuml-highlight (absent from
  # nixpkgs' curated set) resolve too. VS Code itself now comes from Nix, so the
  # visual-studio-code Homebrew cask is dropped; home-manager places the app in
  # ~/Applications/Home Manager Apps and puts `code` on PATH.
  programs.vscode = {
    enable = true;
    profiles.default.extensions = [
      marketplace.eamodio.gitlens
      marketplace.grafana.vscode-jsonnet
      marketplace.shd101wyy.markdown-preview-enhanced
      marketplace.jebbs.plantuml
      # remote-ssh is unfree; nix-vscode-extensions aliases it to the nixpkgs
      # build evaluated under its own pkgs (no allowUnfree). Source it from our
      # pkgs instead, which has allowUnfree = true (modules/baseline.nix).
      pkgs.vscode-extensions.ms-vscode-remote.remote-ssh
      marketplace.golang.go
      marketplace.ms-azuretools.vscode-docker
      marketplace.yog.yog-plantuml-highlight
    ];
  };
}
