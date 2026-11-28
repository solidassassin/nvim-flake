{ lib, ... }:
{
  lsp = {
    servers = {
      gopls.enable = lib.mkDefault true;
      rust_analyzer.enable = lib.mkDefault true;
      zls.enable = lib.mkDefault true;
      tofu_ls.enable = lib.mkDefault true;
      helm_ls.enable = lib.mkDefault true;
      bashls.enable = lib.mkDefault true;
      basedpyright.enable = lib.mkDefault true;
      ruff.enable = lib.mkDefault true;
      nixd = {
        enable = lib.mkDefault true;
        config = {
          formatting = {
            command = lib.mkDefault [ "nixfmt" ];
          };
        };
      };
      marksman.enable = lib.mkDefault true;
      yamlls.enable = lib.mkDefault true;
      jsonls.enable = lib.mkDefault true;
      gitlab_ci_ls.enable = lib.mkDefault true;
      docker_language_server.enable = lib.mkDefault true;
    };

    keymaps = [
      {
        mode = "n";
        key = "<leader>f";
        action = lib.nixvim.mkRaw "function() vim.lsp.buf.format() end";
        options.desc = "Format code";
      }
      {
        mode = "n";
        key = "<leader>g";
        action = lib.nixvim.mkRaw "function() Snacks.picker.lsp_definitions() end";
        options.desc = "Go to definition";
      }
      {
        mode = "n";
        key = "<leader>d";
        action = lib.nixvim.mkRaw "function() Snacks.picker.diagnostics() end";
        options.desc = "Search diagnostics";
      }
      {
        mode = "n";
        key = "<C-d>";
        action = "<cmd>Trouble diagnostics toggle<CR>";
        options.desc = "Toggle diagnostics window (Trouble)";
      }
      {
        mode = "n";
        key = "<leader>a";
        lspBufAction = "code_action";
        options.desc = "Code Actions";
      }
    ];
  };
}
