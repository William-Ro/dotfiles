{ config, ... }:
let
  inherit (config) palette;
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
          fg = palette.on_primary;
          bg = palette.terminal.normal.green;
        };
        count_cut = {
          fg = palette.on_error;
          bg = palette.error;
        };
        count_selected = {
          fg = palette.on_primary;
          bg = palette.primary;
        };
      };
      tabs = {
        active = {
          fg = palette.on_primary;
          bg = palette.primary;
          bold = true;
        };
        inactive = {
          fg = palette.on_surface;
          bg = palette.surface_container;
        };
      };
      mode = {
        normal_main = {
          fg = palette.on_primary;
          bg = palette.primary;
          bold = true;
        };
        normal_alt = {
          fg = palette.primary;
          bg = palette.surface_container;
        };
        select_main = {
          fg = palette.on_error;
          bg = palette.error;
          bold = true;
        };
        select_alt = {
          fg = palette.error;
          bg = palette.surface_container;
        };
        unset_main = {
          fg = palette.on_error;
          bg = palette.error;
          bold = true;
        };
        unset_alt = {
          fg = palette.error;
          bg = palette.surface_container;
        };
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
