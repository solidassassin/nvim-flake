{ lib, ... }:
{
  plugins.sniprun = {
    enable = lib.mkDefault true;
  };
}
