{ lib, ... }:
{
  plugins.conform-nvim = {
    enable = lib.mkDefault true;
    settings = {
      formatters_by_ft.markdown = lib.mkDefault [ "prettier" ];
    };
  };
}
