{ lib, ... }:
{
  plugins.lualine = {
    enable = lib.mkDefault true;
    settings = {
      options = {
        component_separators = lib.mkDefault " ";
        section_separators = lib.mkDefault {
          left = "";
          right = "";
        };
      };
    };
  };
}
