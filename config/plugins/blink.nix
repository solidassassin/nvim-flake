{ lib, ... }:
{
  plugins.blink-cmp = {
    enable = lib.mkDefault true;
    settings = {
      completion = {
        documentation = {
          auto_show = lib.mkDefault true;
        };
      };
      keymap = {
        preset = lib.mkDefault "enter";
        "<Tab>" = lib.mkDefault [
          {
            __raw = ''
              function(cmp)
                if #cmp.get_items() == 1 then
                  return cmp.accept()
                end
              end
            '';
          }
          "select_next"
          "fallback"
        ];
        "<S-Tab>" = lib.mkDefault [
          "select_prev"
          "fallback"
        ];
      };
    };
  };
}
