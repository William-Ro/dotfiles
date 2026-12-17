{ config, ... }:
let
  inherit (config) palette;

  accent = {
    fg = palette.on_primary;
    bg = palette.primary;
  };
  danger = {
    fg = palette.on_error;
    bg = palette.error;
  };
  raised = fg: {
    inherit fg;
    bg = palette.surface_container;
  };
  bold = style: style // { bold = true; };
in
{
  programs.yazi = {
    enable = true;
    shellWrapperName = "y";
    theme = {
      mgr = {
        cwd.fg = palette.primary;
        border_style.fg = palette.outline_variant;
        count_copied = {
          inherit (accent) fg;
          bg = palette.terminal.normal.green;
        };
        count_cut = danger;
        count_selected = accent;
      };
      tabs = {
        active = bold accent;
        inactive = raised palette.on_surface;
      };
      mode = {
        normal_main = bold accent;
        normal_alt = raised palette.primary;
        select_main = bold danger;
        select_alt = raised palette.error;
        unset_main = bold danger;
        unset_alt = raised palette.error;
      };
      which = {
        border.fg = palette.primary;
        cand.fg = palette.secondary;
        rest.fg = palette.terminal.bright.black;
        desc.fg = palette.on_surface_variant;
        separator_style.fg = palette.terminal.bright.black;
      };
      confirm = {
        border.fg = palette.primary;
        title.fg = palette.primary;
      };
      spot = {
        border.fg = palette.primary;
        title.fg = palette.primary;
        tbl_col.fg = palette.secondary;
      };
    };
    settings = {
      manager = {
        sort_by = "natural";
        sort_sensitive = true;
        sort_reverse = false;
        sort_dir_first = true;
        linemode = "none";
        show_hidden = false;
        show_symlink = true;
      };
      preview = {
        image_filter = "lanczos3";
        image_quality = 90;
        tab_size = 1;
        max_width = 600;
        max_height = 900;
        cache_dir = "";
        ueberzug_scale = 1;
        ueberzug_offset = [
          0
          0
          0
          0
        ];
      };
    };
  };
}
