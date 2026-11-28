{ config, lib, ... }:
{
  plugins = {
    web-devicons.enable = lib.mkDefault (
      config.plugins.barbar.enable || config.plugins.lualine.enable || config.plugins.markview.enable
    );
    friendly-snippets.enable = lib.mkDefault config.plugins.blink-cmp.enable;
    blink-pairs.enable = lib.mkDefault config.plugins.blink-cmp.enable;
    nui.enable = lib.mkDefault config.plugins.noice.enable;
    notify.enable = lib.mkDefault config.plugins.noice.enable;
    ts-comments.enable = lib.mkDefault config.plugins.treesitter.enable;
  };
}
