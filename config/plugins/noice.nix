{ lib, ... }:
{
  plugins.noice = {
    enable = lib.mkDefault true;
  };
}
