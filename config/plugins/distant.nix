{ lib, ... }:
{
  plugins.distant = {
    enable = lib.mkDefault true;
  };
}
