{ lib, ... }:
{
  plugins.snacks = {
    enable = lib.mkDefault true;
    settings = {
      explorer = {
        enabled = true;
        replace_netrw = lib.mkDefault true;
      };
      input.enabled = true;
      select.enabled = true;
      notifier.enabled = true;
      picker = {
        enabled = true;
        sources = {
          explorer.hidden = true;
          files.hidden = true;
          grep.hidden = true;
        };
      };
      dashboard = {
        enabled = true;
        sections = lib.mkDefault [
          { section = "header"; }
          {
            icon = " ";
            title = "Keymaps";
            section = "keys";
            indent = 2;
            padding = 1;
          }
          {
            icon = " ";
            title = "Recent Files";
            section = "recent_files";
            indent = 2;
            padding = 1;
          }
          {
            icon = " ";
            title = "Projects";
            section = "projects";
            indent = 2;
            padding = 1;
          }
        ];
      };
      bigfile.enabled = true;
      words.enabled = true;
      indent.enabled = true;
    };
  };
}
