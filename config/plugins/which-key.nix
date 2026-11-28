{ lib, ... }:
{
  plugins.which-key = {
    enable = lib.mkDefault true;
    settings = {
      preset = lib.mkDefault "modern";
      delay = lib.mkDefault 200;
      icons.group = "";
    };
  };
}
