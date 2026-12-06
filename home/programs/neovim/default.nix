{ pkgs, theme, ... }:
{
  programs.neovim = {
    enable        = true;
    defaultEditor = true;
    viAlias       = true;
    vimAlias      = true;

    plugins = with pkgs.vimPlugins; [
      theme.apps.neovim.plugin

      nvim-tree-lua
      nvim-web-devicons
      lualine-nvim

      (nvim-treesitter.withPlugins (p: [
        p.nix p.lua p.python p.javascript p.typescript p.rust p.go
        p.java p.c p.cpp p.bash p.json p.yaml p.toml p.html p.css p.markdown
      ]))

      telescope-nvim
      telescope-fzf-native-nvim

      nvim-lspconfig

      nvim-cmp
      cmp-nvim-lsp
      cmp-buffer
      cmp-path
      luasnip
      cmp_luasnip

      gitsigns-nvim
      nvim-autopairs
      indent-blankline-nvim
    ];

    initLua = ''
      vim.o.background = "${if theme.dark then "dark" else "light"}"
      vim.cmd.colorscheme("${theme.apps.neovim.colorscheme}")
      vim.g.lualine_theme = "${theme.apps.neovim.lualine}"
    '' + builtins.readFile ./init.lua;

    extraPackages = with pkgs; [ ripgrep fd ];
  };
}
