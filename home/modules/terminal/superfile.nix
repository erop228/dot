{ config, pkgs, ... }:

{
  home.packages = [ pkgs.superfile ];

  xdg.configFile."superfile/config.toml".text = ''
    editor = "nvim"
    dir_editor = "nvim"
    auto_check_update = true
    cd_on_quit = false
    default_open_file_preview = true
    show_image_preview = true
    show_panel_footer_info = true
    default_directory = "."
    file_size_use_si = false
    default_sort_type = 0
    sort_order_reversed = false
    case_sensitive_sort = false
    shell_close_on_success = false
    page_scroll_size = 0
    debug = false
    ignore_missing_fields = false
    file_panel_extra_columns = 0
    file_panel_name_percent = 50

    theme = "catppuccin-mocha"
    code_previewer = ""
    nerdfont = true
    show_select_icons = true
    transparent_background = false
    file_preview_width = 0
    enable_file_preview_border = false
    sidebar_width = 20
    sidebar_sections = ["home", "pinned", "disks"]

    border_top = '─'
    border_bottom = '─'
    border_left = '│'
    border_right = '│'
    border_top_left = '╭'
    border_top_right = '╮'
    border_bottom_left = '╰'
    border_bottom_right = '╯'
    border_middle_left = '├'
    border_middle_right = '┤'

    metadata = false
    enable_md5_checksum = false
    zoxide_support = false

    [open_with]
  '';

  xdg.configFile."superfile/hotkeys.toml".text = ''
    confirm = ['enter', 'right', 'l']
    cd_quit = ['Q', '']
    quit = ['q', 'esc']

    list_down = ['down', 'j']
    list_up = ['up', 'k']
    page_down = ['pgdown', '']
    page_up = ['pgup', '']

    close_file_panel = ['w', '']
    create_new_file_panel = ['n', '']
    next_file_panel = ['tab', 'L']
    open_sort_options_menu = ['o', '']
    pinned_directory = ['P', '']
    previous_file_panel = ['shift+left', 'H']
    split_file_panel = ['N', '']
    toggle_file_preview_panel = ['f', '']
    toggle_reverse_sort = ['R', '']

    copy_items = ['ctrl+c', '']
    cut_items = ['ctrl+x', '']
    delete_items = ['ctrl+d', 'delete', '']
    paste_items = ['ctrl+v', 'ctrl+w', '']
    permanently_delete_items = ['D', '']

    confirm_typing = ['enter', '']
    cancel_typing = ['ctrl+c', 'esc']

    parent_directory = ['h', 'left', 'backspace']
    search_bar = ['/', '']
    file_panel_select_all_items = ['A', '']
  '';
}
