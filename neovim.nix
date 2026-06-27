{ config, pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    extraPackages = with pkgs; [
      csharp-ls
      netcoredbg
      ripgrep   # telescope/grep backend
      fd        # telescope file-finding backend
    ];

    plugins = with pkgs.vimPlugins; [
      # --- LSP ---
      nvim-lspconfig

      # --- Completion ---
      blink-cmp

      # --- Treesitter ---
      (nvim-treesitter.withPlugins (p: [
        p.c_sharp
        p.nix
        p.lua
        p.bash
        p.json
        p.markdown
        p.markdown_inline
      ]))

      # --- DAP ---
      nvim-dap
      nvim-dap-ui
      nvim-nio   # required dependency of nvim-dap-ui

      # --- Quality of life ---
      telescope-nvim
      plenary-nvim   # telescope dependency
      which-key-nvim
      gitsigns-nvim
      lualine-nvim
    ];

    extraLuaConfig = ''
      -- ===================================================================
      -- General editor settings
      -- ===================================================================
      vim.g.mapleader = " "
      vim.opt.number = true
      vim.opt.relativenumber = true
      vim.opt.expandtab = true
      vim.opt.shiftwidth = 4
      vim.opt.tabstop = 4
      vim.opt.termguicolors = true
      vim.opt.signcolumn = "yes"
      vim.opt.updatetime = 200       -- faster CursorHold-triggered diagnostics
      vim.opt.timeoutlen = 300       -- snappier which-key / multi-key sequences

      -- ===================================================================
      -- LSP
      -- ===================================================================
      local lspconfig = require("lspconfig")

      lspconfig.csharp_ls.setup({})

      -- ===================================================================
      -- Completion (blink.cmp)
      -- ===================================================================
      require("blink.cmp").setup({
        keymap = { preset = "default" },
        appearance = { nerd_font_variant = "mono" },
        sources = {
          default = { "lsp", "path", "buffer" },
        },
      })

      -- ===================================================================
      -- Treesitter
      -- ===================================================================
      require("nvim-treesitter.configs").setup({
        highlight = { enable = true },
        indent = { enable = true },
      })

      -- ===================================================================
      -- DAP — C# via netcoredbg
      -- ===================================================================
      local dap = require("dap")
      dap.adapters.coreclr = {
        type = "executable",
        command = "${pkgs.netcoredbg}/bin/netcoredbg",
        args = { "--interpreter=vscode" },
      }
      dap.configurations.cs = {
        {
          type = "coreclr",
          name = "launch - netcoredbg",
          request = "launch",
          program = function()
            return vim.fn.input(
              "Path to dll: ",
              vim.fn.getcwd() .. "/bin/Debug/",
              "file"
            )
          end,
        },
      }
      require("dapui").setup()

      -- ===================================================================
      -- Telescope
      -- ===================================================================
      require("telescope").setup({})

      -- ===================================================================
      -- which-key
      -- ===================================================================
      require("which-key").setup({})

      -- ===================================================================
      -- gitsigns / lualine
      -- ===================================================================
      require("gitsigns").setup({})
      require("lualine").setup({})

      -- ===================================================================
      -- Keymaps
      -- ===================================================================
      local map = vim.keymap.set
      map("n", "<leader>ff", "<cmd>Telescope find_files<CR>")
      map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>")
      map("n", "<leader>fb", "<cmd>Telescope buffers<CR>")

      map("n", "gd", vim.lsp.buf.definition)
      map("n", "K", vim.lsp.buf.hover)
      map("n", "<leader>rn", vim.lsp.buf.rename)
      map("n", "<leader>ca", vim.lsp.buf.code_action)

      map("n", "<leader>db", dap.toggle_breakpoint)
      map("n", "<leader>dc", dap.continue)
      map("n", "<leader>do", dap.step_over)
      map("n", "<leader>di", dap.step_into)
      map("n", "<leader>du", function() require("dapui").toggle() end)
    '';
  };
}
