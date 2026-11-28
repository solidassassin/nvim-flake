{ lib, ... }:
{
  plugins.grug-far = {
    enable = lib.mkDefault true;
    settings = {
      transient = lib.mkDefault true;
      keymaps = {
        close = {
          n = lib.mkDefault "<Esc>";
        };
      };
    };
  };
}
