{ config, lib, ... }:
{
  globals = lib.mapAttrs (_: lib.mkDefault) {
    mapleader = " ";
  };

  # There are also keymaps located in `lsp-servers.nix` for LSP specifically
  keymaps = [
    # Some alternative keymaps
    {
      mode = "n";
      key = "<C-Left>";
      action = "<C-w>h";
      options = {
        desc = "Jump to the Left Window";
        remap = true;
        silent = true;
      };
    }
    {
      mode = "n";
      key = "<C-Right>";
      action = "<C-w>l";
      options = {
        desc = "Jump to the Right Window";
        remap = true;
        silent = true;
      };
    }
    {
      mode = "n";
      key = "<C-Down>";
      action = "<C-w>j";
      options = {
        desc = "Jump to the Lower Window";
        remap = true;
        silent = true;
      };
    }
    {
      mode = "n";
      key = "<C-Up>";
      action = "<C-w>k";
      options = {
        desc = "Jump to the Upper Window";
        remap = true;
        silent = true;
      };
    }
    {
      mode = "t";
      key = "<C-Left>";
      action = ''<C-\><C-n><C-w>h'';
      options = {
        desc = "Jump to the Left Window";
        remap = true;
        silent = true;
      };
    }
    {
      mode = "t";
      key = "<C-Right>";
      action = ''<C-\><C-n><C-w>l'';
      options = {
        desc = "Jump to the Right Window";
        remap = true;
        silent = true;
      };
    }
    {
      mode = "t";
      key = "<C-Down>";
      action = ''<C-\><C-n><C-w>j'';
      options = {
        desc = "Jump to the Lower Window";
        remap = true;
        silent = true;
      };
    }
    {
      mode = "t";
      key = "<C-Up>";
      action = ''<C-\><C-n><C-w>k'';
      options = {
        desc = "Jump to the Upper Window";
        remap = true;
        silent = true;
      };
    }
    {
      mode = "n";
      key = "<leader>c";
      action = "gcc";
      options = {
        desc = "Toggle comment on current line";
        remap = true;
        silent = true;
      };
    }
    {
      mode = "x";
      key = "<leader>c";
      action = "gc";
      options = {
        desc = "Toggle comment on selection";
        remap = true;
        silent = true;
      };
    }
    {
      mode = "v";
      key = ">";
      action = ">gv";
      options = {
        desc = "Indent right";
        silent = true;
      };
    }
    {
      mode = "v";
      key = "<";
      action = "<gv";
      options = {
        desc = "Indent left";
        silent = true;
      };
    }
  ]
  # Barbar
  ++ lib.optionals config.plugins.barbar.enable (
    map (n: {
      mode = "n";
      key = "<C-${toString n}>";
      action = "<Cmd>BufferGoto ${toString n}<CR>";
      options.desc = "Go to tab ${toString n}";
    }) (lib.range 1 9)
  )
  ++ lib.optionals config.plugins.barbar.enable [
    {
      mode = "n";
      key = "<C-c>";
      action = "<Cmd>BufferClose<CR>";
      options.desc = "Close current tab";
    }
  ]
  # Flash
  ++ lib.optionals config.plugins.flash.enable [
    {
      mode = [
        "n"
        "x"
        "o"
      ];
      key = "f";
      action = lib.nixvim.mkRaw "function() require('flash').jump() end";
      options.desc = "Jump around with Flash";
    }
  ]
  # Gitsigns
  ++ lib.optionals config.plugins.gitsigns.enable [
    {
      mode = "n";
      key = "<leader>b";
      action = "<cmd>Gitsigns blame<CR>";
      options.desc = "Show Git blame";
    }
    {
      mode = "n";
      key = "<leader>t";
      action = "<cmd>Gitsigns diffthis<CR>";
      options.desc = "Show Git diff";
    }
  ]
  # Grug Far
  ++ lib.optionals config.plugins.grug-far.enable [
    {
      mode = "n";
      key = "<leader>r";
      action = lib.nixvim.mkRaw "function() require('grug-far').open({ prefills = { paths = vim.fn.expand('%') } }) end";
      options = {
        desc = "Find and replace in current file";
        silent = true;
      };
    }
    {
      mode = "n";
      key = "<leader>R";
      action = lib.nixvim.mkRaw "function() require('grug-far').open() end";
      options = {
        desc = "Find and replace";
        silent = true;
      };
    }
    {
      mode = "v";
      key = "<leader>r";
      action = lib.nixvim.mkRaw "function() require('grug-far').with_visual_selection({ prefills = { paths = vim.fn.expand('%') } }) end";
      options = {
        desc = "Replace selection in current file";
        silent = true;
      };
    }
    {
      mode = "v";
      key = "<leader>R";
      action = lib.nixvim.mkRaw "function() require('grug-far').with_visual_selection() end";
      options = {
        desc = "Replace selection";
        silent = true;
      };
    }
  ]
  # Snacks
  ++ lib.optionals config.plugins.snacks.enable [
    {
      mode = "n";
      key = "<C-p>";
      action = lib.nixvim.mkRaw "function() Snacks.picker() end";
      options.desc = "Open the Snacks picker menu";
    }
    {
      mode = [
        "n"
        "t"
      ];
      key = "<C-t>";
      action = lib.nixvim.mkRaw "function() Snacks.terminal.toggle() end";
      options.desc = "Toggle terminal";
    }
    {
      mode = "n";
      key = "<leader>s";
      action = lib.nixvim.mkRaw "function() Snacks.picker.lines() end";
      options.desc = "Search within the current file";
    }
    {
      mode = "n";
      key = "<leader>S";
      action = lib.nixvim.mkRaw "function() Snacks.picker.grep() end";
      options.desc = "Search within the entire project";
    }
    {
      mode = "n";
      key = "<C-e>";
      action = lib.nixvim.mkRaw "function() Snacks.picker.explorer() end";
      options.desc = "Toggle file explorer";
    }
  ];
}
