{ lib, ... }:
{
  plugins.barbar = {
    enable = lib.mkDefault true;
  };
}
