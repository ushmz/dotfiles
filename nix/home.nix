{ config, lib, ... }:
let
  link = path: {
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/${path}";
  };
in
{
  home.file =
    lib.genAttrs [
      ".config/alacritty/alacritty.toml"
      ".config/cspell/cspell.json"
      ".config/cspell/dotfiles.txt"
      ".config/gh-dash/config.yml"
      ".config/gh/config.yml"
      ".config/ghostty/config"
      ".config/git/aliases"
      ".config/git/config"
      ".config/git/ignore"
      ".config/git/message"
      ".config/homebrew/trust.json"
      ".config/karabiner/assets/complex_modifications/tmux-prefix.json"
      ".config/kitty/kitty.conf"
      ".config/less/lesskey"
      ".config/navi/config.yaml"
      ".config/nvim/after"
      ".config/nvim/init.lua"
      ".config/nvim/lazy-lock.json"
      ".config/nvim/lua"
      ".config/python/pythonrc.py"
      ".config/tmux/battery"
      ".config/tmux/ssid"
      ".config/tmux/tmux.conf"
      ".config/wezterm/wezterm.lua"
      ".local/share/navi/cheats/bluetooth.cheat"
    ] link
    // {
      ".zshrc" = link "zshrc.d/.zshrc";
      ".zprofile" = link "zprofile.d/.zprofile";
      ".config/starship.toml" = link ".config/starship/starship.toml";
      ".config/tig/config" = link ".config/tig/config/.tigrc";
      ".config/colima/default/colima.yaml" = link ".config/colima/default.yaml";
      ".config/wgetrc".text = "hsts-file = ${config.home.homeDirectory}/.cache/wget-hsts\n";
    };
}
