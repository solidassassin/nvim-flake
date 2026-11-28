{ lib, ... }:
{
  plugins.trouble = {
    enable = lib.mkDefault true;
  };
}
