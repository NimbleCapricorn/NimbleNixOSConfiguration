{ pkgs, ... }:
{
  programs.nixvim = {
    enable = true;
    opts = {
      number = true;
      relativenumber = true;
      shiftwidth = 2;
    };
    colorschemes.catppuccin = {
      enable = true;
      settings.flavour = "frappe";
    };
    clipboard.providers.wl-copy.enable = true;
    plugins = {
      lightline.enable = true;
      luasnip.enable = true;
      clangd-extensions.enable = true;
      fugitive.enable = true;
      neo-tree.enable = true;
      telescope.enable = true;
      web-devicons.enable = true;
      treesitter.enable = true;
      indent-blankline.enable = true;
      tagbar.enable = true;
      cmp = {
        enable = true;
	settings = {
	  snippet.expand = ''
	    function(args)
	      require('luasnip').lsp_expand(args.body)
	    end
	  '';
	  sources = [
            {name = "nvim_lsp";}
            {name = "path";}
            {name = "buffer";}
          ];
          mapping = {
            "<C-Space>" = "cmp.mapping.complete()";
            "<C-d>" = "cmp.mapping.scroll_docs(-4)";
            "<C-e>" = "cmp.mapping.close()";
            "<C-f>" = "cmp.mapping.scroll_docs(4)";
            "<CR>" = "cmp.mapping.confirm({ select = true })";
            "<S-Tab>" = "cmp.mapping.select_prev_item()";
            "<Tab>" = "cmp.mapping.select_next_item()";
          };
	};
      };
      lsp = {
        enable = true;
        servers = {
          clangd.enable = true;
          marksman.enable = true;
          nixd.enable = true;
	  ruff.enable = true;
          rust_analyzer = {
            enable = true;
            # Uses cargo and rustc from PATH (development.nix or a dev shell)
            installCargo = false;
            installRustc = false;
          };
          # TypeScript 7's built-in language server (`tsc --lsp`)
          tsc.enable = true;
          typos_lsp.enable = true;
	  gopls.enable = true;
        };
      };
      dap = {
	enable = true;
      };
      dap-go = {
	enable = true;
      };
    
    };
  };
}
