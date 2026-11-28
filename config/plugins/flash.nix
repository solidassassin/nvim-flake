{ lib, ... }:
{
  plugins.flash = {
    enable = lib.mkDefault true;
  };
}
