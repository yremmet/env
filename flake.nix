{
  description = "Yannics Darwin System Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";

    home-manager.url = "github:nix-community/home-manager/master";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # Installs / adopts the Homebrew prefix declaratively, so casks + mas apps
    # are driven entirely by nix-darwin (no imperative `brew` bootstrap).
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";

    # Full VS Code marketplace mirror (covers extensions missing from nixpkgs).
    nix-vscode-extensions.url = "github:nix-community/nix-vscode-extensions";
    nix-vscode-extensions.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs@{ self, nixpkgs, nix-darwin, home-manager, nix-homebrew, nix-vscode-extensions }:
  let
    user = "yremmet-zarotiadis";

    mkDarwin = hostModule: nix-darwin.lib.darwinSystem {
      specialArgs = { inherit inputs self; };
      modules = [
        ./modules/baseline.nix
        hostModule

        # Required by recent nix-darwin for user-scoped homebrew / defaults.
        { system.primaryUser = user; }

        # Declarative Homebrew prefix (adopts the existing /opt/homebrew).
        nix-homebrew.darwinModules.nix-homebrew
        {
          nix-homebrew = {
            enable = true;
            user = user;
            autoMigrate = true;
          };
        }

        # home-manager as a nix-darwin module (dotfiles, VS Code, etc.).
        home-manager.darwinModules.home-manager
        {
          users.users.${user}.home = "/Users/${user}";
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit inputs; };
          home-manager.users.${user} = import ./home/home.nix;
        }

        { system.configurationRevision = self.rev or self.dirtyRev or null; }
      ];
    };
  in
  {
    # Build/switch with:  darwin-rebuild switch --flake .#evoila   (or .#sva)
    darwinConfigurations = {
      evoila = mkDarwin ./hosts/evoila.nix;
      sva = mkDarwin ./hosts/sva.nix;
      # Keep the old attribute working during the transition.
      macbook = mkDarwin ./hosts/evoila.nix;
    };
  };
}
