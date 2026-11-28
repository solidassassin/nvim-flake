{ lib, ... }:
{
  plugins.markview = {
    enable = lib.mkDefault true;
    settings = {
      preview.icon_provider = "devicons";
    };
  };
}
