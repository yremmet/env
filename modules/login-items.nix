{ lib, ... }:
let
  user = "yremmet-zarotiadis";
in
{
  # Replaces setupLoginItems (six osascript calls in setup/mac).
  #
  # nix-darwin has no native "login items" option. Two complementary mechanisms:
  #
  # 1. launchd user agents for the menu-bar / background apps that should start
  #    at login and be restarted if they die. This is the idiomatic declarative
  #    approach and is more robust than a login item (it relaunches on crash).
  #    Hammerspoon + AlDente are installed as casks; Syncthing is not installed
  #    by any bundle today — add the cask and uncomment to use it.
  launchd.user.agents = {
    hammerspoon = {
      command = "/Applications/Hammerspoon.app/Contents/MacOS/Hammerspoon";
      serviceConfig = {
        RunAtLoad = true;
        KeepAlive = true;
        ProcessType = "Interactive";
      };
    };
    aldente = {
      command = "/Applications/AlDente.app/Contents/MacOS/AlDente";
      serviceConfig = {
        RunAtLoad = true;
        KeepAlive = true;
        ProcessType = "Interactive";
      };
    };
    # syncthing = {
    #   command = "/Applications/Syncthing.app/Contents/MacOS/Syncthing";
    #   serviceConfig = { RunAtLoad = true; KeepAlive = true; };
    # };
  };

  # 2. True GUI "login items" (System Settings -> General -> Login Items) for
  #    apps that expect to be registered there. Runs in the logged-in user's GUI
  #    session via `launchctl asuser`. Idempotent (the old script blindly
  #    appended a duplicate on every run) and tolerant of a missing app or no
  #    active GUI session (never hard-fails the activation).
  system.activationScripts.postActivation.text = lib.mkAfter ''
    uid=$(/usr/bin/id -u ${user} 2>/dev/null || true)
    if [ -n "$uid" ]; then
      add_login_item() {
        name="$1"; path="$2"
        [ -e "$path" ] || { echo "login item: $path missing, skipping"; return 0; }
        existing=$(/bin/launchctl asuser "$uid" sudo -u ${user} \
          /usr/bin/osascript -e 'tell application "System Events" to get the name of every login item' 2>/dev/null || true)
        case "$existing" in
          *"$name"*) echo "login item: $name already present" ;;
          *)
            /bin/launchctl asuser "$uid" sudo -u ${user} \
              /usr/bin/osascript -e "tell application \"System Events\" to make login item at end with properties {path:\"$path\", hidden:false}" >/dev/null 2>&1 || true
            echo "login item: added $name"
            ;;
        esac
      }
      add_login_item "Alfred 5" "/Applications/Alfred 5.app"
      add_login_item "Magnet" "/Applications/Magnet.app"
      add_login_item "Bartender 5" "/Applications/Bartender 5.app"
    fi
  '';
}
