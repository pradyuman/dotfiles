{
  inputs,
  lib,
  pkgs,
  ...
}:

let
  lsp-servers = with pkgs; {
    # Languages
    inherit nixd;
    bashls = bash-language-server;
    lua_ls = lua-language-server;
    tsc = typescript;

    # Web
    inherit biome;
    cssls = vscode-langservers-extracted;
    html = vscode-langservers-extracted;

    # Data and documents
    inherit marksman taplo;
    jsonls = vscode-langservers-extracted;
    yamlls = yaml-language-server;
  };
  rustowl = inputs.rustowl.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  programs.neovim = {
    enable = true;
    sideloadInitLua = true;

    plugins = with pkgs.vimPlugins; [
      blink-cmp
      codediff-nvim
      conform-nvim
      grug-far-nvim
      lualine-nvim
      mini-clue
      mini-extra
      mini-icons
      mini-jump2d
      mini-pairs
      mini-pick
      neo-tree-nvim
      neogit
      nvim-lspconfig
      nvim-treesitter.withAllGrammars
      rustaceanvim
      rustowl.rustowl-nvim
      zen-nvim
    ];

    extraPackages = lib.unique (builtins.attrValues lsp-servers) ++ [
      rustowl.rustowl
      pkgs.rust-analyzer
      pkgs.stylua
    ];

    initLua = ''
      vim.lsp.enable(${lib.generators.toLua { } (builtins.attrNames lsp-servers)})
    '';
  };

  xdg.configFile."nvim".source = ./.;
}
