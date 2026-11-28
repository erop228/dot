{ config, pkgs, ... }:

{
  programs.yazi = {
    enable = true;
    enableFishIntegration = true;
  };

  xdg.configFile."yazi/yazi.toml".text = ''
    [mgr]
    ratio = [1, 4, 3]
    sort_by = "natural"
    sort_dir_first = true
    sort_sensitive = false
    show_hidden = true
    show_symlink = true
    linemode = "size"
    scrolloff = 5
    mouse_events = ["click", "scroll"]

    [preview]
    wrap = "yes"
    tab_size = 2
    max_width = 1000
    max_height = 1000

    [opener]
    edit = [{ run = 'nvim "$@"', desc = "Edit", block = true, for = "unix" }]
    open = [{ run = 'xdg-open "$1"', desc = "Open", orphan = true, for = "linux" }]
  '';

  xdg.configFile."yazi/keymap.toml".text = ''
    [mgr]
    prepend_keymap = [
      { on = "j", run = "arrow 1", desc = "Down" },
      { on = "k", run = "arrow -1", desc = "Up" },
      { on = "h", run = "leave", desc = "Parent directory" },
      { on = "l", run = "enter", desc = "Open" },
      { on = "v", run = "visual_mode", desc = "Selection mode" },
      { on = "<Space>", run = "toggle", desc = "Select file" },
      { on = "A", run = "toggle_all", desc = "Select all" },
      { on = "y", run = "yank", desc = "Copy" },
      { on = "x", run = "yank --cut", desc = "Cut" },
      { on = "p", run = "paste", desc = "Paste" },
      { on = "d", run = "remove", desc = "Move to trash" },
      { on = "D", run = "remove --permanently", desc = "Delete permanently" },
      { on = "a", run = "create", desc = "Create" },
      { on = "r", run = "rename --cursor=before_ext", desc = "Rename" },
      { on = ".", run = "hidden toggle", desc = "Toggle hidden" },
      { on = "n", run = "tab_create --current", desc = "New tab" },
      { on = "w", run = "close", desc = "Close tab" },
      { on = "<Tab>", run = "tab_switch 1 --relative", desc = "Next tab" },
      { on = "<S-Tab>", run = "tab_switch -1 --relative", desc = "Previous tab" },
      { on = "/", run = "find --smart", desc = "Find" },
      { on = "?", run = "help", desc = "Help" },
      { on = "q", run = "quit", desc = "Quit" }
    ]
  '';

  xdg.configFile."yazi/theme.toml".text = ''
    [app]
    overall = { bg = "#101413", fg = "#dfe3e0" }

    [mgr]
    cwd = { fg = "#79d7c1" }
    marker_copied = { fg = "#79d7c1", bg = "#79d7c1" }
    marker_cut = { fg = "#ffb4ab", bg = "#ffb4ab" }
    marker_selected = { fg = "#d0bcff", bg = "#d0bcff" }
    border_symbol = "│"
    border_style = { fg = "#3e4945" }

    [tabs]
    active = { fg = "#00382e", bg = "#79d7c1", bold = true }
    inactive = { fg = "#aacec3", bg = "#1c211f" }

    [mode]
    normal_main = { fg = "#00382e", bg = "#79d7c1", bold = true }
    normal_alt = { fg = "#aacec3", bg = "#1c211f" }
    select_main = { fg = "#372463", bg = "#d0bcff", bold = true }
    select_alt = { fg = "#d0bcff", bg = "#1c211f" }
  '';
}
