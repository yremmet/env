{ pkgs, ... }:
{
  # Replaces installHackFont (curl + unzip of Hack v3.003 into /Library/Fonts).
  # dotfiles/.config/starship.toml uses Nerd Font / powerline glyphs, so install
  # the Nerd Font variant (family "Hack Nerd Font") alongside plain Hack
  # (family "Hack") to cover whatever the terminal/prompt references.
  fonts.packages = [
    pkgs.hack-font
    pkgs.nerd-fonts.hack
  ];
}
