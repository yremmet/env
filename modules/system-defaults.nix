{ ... }:
let
  repo = "/Users/yremmet-zarotiadis/env";
in
{
  # Replaces the imperative `defaults write` calls in setup/mac
  # (setupDock + setSaneDefaults + the iterm PrefsCustomFolder write).
  # nix-darwin runs `activateSettings`, so the old `killall Dock` is automatic.
  system.defaults = {
    dock = {
      orientation = "left";
      static-only = true;          # show only running apps (no recents)
      autohide = true;
      autohide-delay = 0.0;
      autohide-time-modifier = 0.0;
    };

    screensaver = {
      askForPassword = true;
      askForPasswordDelay = 0;
    };

    # Domains without a dedicated nix-darwin option.
    CustomUserPreferences = {
      # Point iTerm2 at the prefs checked into this repo. The original only set
      # PrefsCustomFolder; LoadPrefsFromCustomFolder is what actually makes iTerm
      # read from it, so set both.
      "com.googlecode.iterm2" = {
        PrefsCustomFolder = "${repo}/mac/iterm";
        LoadPrefsFromCustomFolder = true;
      };
    };
  };

  # Note: the old setup/mac also disabled Java in Safari and ran `languagesetup`.
  # Both are dropped: Safari removed Java (and the keys are blocked by Safari's
  # sandbox on modern macOS), and `languagesetup` is a one-shot installer step —
  # locale is set via environment.variables.LANG in modules/baseline.nix instead.
}
