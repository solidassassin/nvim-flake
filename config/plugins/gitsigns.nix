{ lib, ... }:
{
  plugins.gitsigns = {
    enable = lib.mkDefault true;
    settings = {
      current_line_blame = lib.mkDefault true;
    };
  };
}
