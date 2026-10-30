{ pkgs, ... }:
{
  imports = [ ../shared/hyprland.nix ];
  xdg.configFile."hypr/hyprland.lua".source = ./hyprland.lua;
  xdg.configFile."hypr/paths.lua".text = with pkgs; ''
    local M = {}

    M.firefox = "${firefox}/bin/firefox"
    M.keepassxc = "${keepassxc}/bin/keepassxc"
    M.gtk_launch = "${pkgs.gtk3}/bin/gtk-launch"
    M.alacritty = "${alacritty}/bin/alacritty"
    M.zellij = "${zellij}/bin/zellij"
    M.loginctl = "${pkgs.systemd}/bin/loginctl"
    M.neomutt = "${pkgs.writeShellScript "neomutt" ''
      # launched without a shell, so nushell's GPG_TTY setup never runs
      export GPG_TTY="$(${coreutils}/bin/tty)"
      exec ${neomutt}/bin/neomutt "$@"
    ''}"

    return M
  '';
}
