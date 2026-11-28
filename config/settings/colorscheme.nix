{ config, lib, ... }:
{
  highlightOverride = {
    "@comment.todo" = lib.mkDefault {
      fg = "#f9e2af";
      bold = true;
    };
  };

  colorschemes.catppuccin = {
    enable = lib.mkDefault true;
    settings = {
      flavour = lib.mkDefault "mocha";
      term_colors = lib.mkDefault true;
      transparent_background = lib.mkDefault false;

      color_overrides = lib.mkDefault {
        mocha = {
          base = "#000000";
          mantle = "#000000";
          crust = "#000000";
        };
      };

      integrations = {
        barbar = lib.mkDefault config.plugins.barbar.enable;
        blink_cmp = lib.mkIf config.plugins.blink-cmp.enable {
          style = lib.mkDefault "bordered";
        };
        blink_indent = lib.mkDefault config.plugins.blink-indent.enable;
        blink_pairs = lib.mkDefault config.plugins.blink-pairs.enable;
        flash = lib.mkDefault config.plugins.flash.enable;
        gitsigns = lib.mkDefault config.plugins.gitsigns.enable;
        markview = lib.mkDefault config.plugins.markview.enable;
        treesitter = lib.mkDefault config.plugins.treesitter.enable;
        notify = lib.mkDefault config.plugins.notify.enable;
        noice = lib.mkDefault config.plugins.noice.enable;
        snacks = {
          enabled = lib.mkDefault config.plugins.snacks.enable;
          indent_scope_color = lib.mkDefault "";
        };
        which_key = lib.mkDefault config.plugins.which-key.enable;
      };
    };
  };
}
