{
  config,
  lib,
  pkgs,
  ...
}:
{
  extraPackages =
    lib.optionals config.plugins.snacks.enable [ pkgs.fd ]
    ++ lib.optionals (config.plugins.lsp.enable && config.lsp.servers.nixd.enable) [ pkgs.nixfmt ]
    ++ lib.optionals config.plugins.grug-far.enable [ pkgs.ripgrep ]
    ++ lib.optionals config.plugins.conform-nvim.enable [ pkgs.prettier ];
}
