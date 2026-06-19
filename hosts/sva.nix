{ ... }:
{
  # Was envs/sva: TYPE=macOS, BUNDLES="Quickstart Essentials",
  # HOSTNAME=yannic-macbook, no LOCKMESSAGE.
  myBundles.essentials.enable = true;
  myBundles.quickstart.enable = true;

  networking.hostName = "yannic-macbook";
  networking.localHostName = "yannic-macbook";
  networking.computerName = "yannic-macbook";

  # sva set no LOCKMESSAGE. To restore a login-window message:
  # system.defaults.loginwindow.LoginwindowText = "If found, contact ...";
}
