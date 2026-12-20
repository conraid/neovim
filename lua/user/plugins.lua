-- ~/.config/nvim/lua/user/plugins.lua

-- 0. Check if we are running as root
local is_root = os.getenv("USER") == "root"

-- 1. Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- 2. Initialize lazy.nvim
require("lazy").setup({
  -- Development Tools
  { "stevearc/conform.nvim" },
  { "mfussenegger/nvim-lint" },
  -- { "github/copilot.vim", enabled = not is_root },
  --{
  --"github/copilot.vim",
  --enabled = not is_root,
  --config = function()
  --  require("user.copilot")
  --end,
  --},
  -- GitHub Copilot
  {
    "zbirenbaum/copilot.lua",
    enabled = not is_root,
    cmd = "Copilot",
    event = "InsertEnter",
    dependencies = {
      {
        "copilotlsp-nvim/copilot-lsp",
        init = function()
          vim.g.copilot_nes_debounce = 500
        end,
      },
    },
    opts = {
      suggestion = {
        enabled = true,
        auto_trigger = true,
        hide_during_completion = true,
        keymap = {
          accept = "<TAB>",
          accept_word = "<C-j>",
          next = "<M-]>",
          prev = "<M-[>",
          dismiss = "<C-]>",
        },
      },
      nes = {
        enabled = true,
        keymap = {
          accept_and_goto = "<C-g>",
          accept = "<C-l>",
          dismiss = "<Esc>",
        },
      },
      panel = {
        enabled = false,
      },
    },
  },
  "Yggdroot/indentLine",
  "preservim/nerdcommenter",

  -- Treesitter: Se root, non facciamo TSUpdate automatico per evitare ricompilazioni
--  {
--    "nvim-treesitter/nvim-treesitter",
--    build = is_root and nil or ":TSUpdate"
--  },

  --"ervandew/supertab",

  -- UI / Appearance
  "vim-airline/vim-airline",
  "vim-airline/vim-airline-themes",
  "ntpeters/vim-better-whitespace",
  "chrisbra/Colorizer",
  "nvim-tree/nvim-web-devicons",

  -- Editor Support
  "editorconfig/editorconfig-vim",
  "tpope/vim-surround",

  -- Gestione Git con Neogit
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",         -- Utility Lua usate da tantissimi plugin
      "sindrets/diffview.nvim",        -- Splendida visualizzazione dei diff dei file
      "nvim-telescope/telescope.nvim", -- Per i menu di scelta rapida dei branch/commit
    },
    config = function()
      require("user.neogit")
    end,
  },

}, {
  ui = {
    border = "rounded",
  },
})
