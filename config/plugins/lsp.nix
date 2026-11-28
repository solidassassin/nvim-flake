{ lib, ... }:
{
  plugins.lsp = {
    enable = lib.mkDefault true;
  };
}
