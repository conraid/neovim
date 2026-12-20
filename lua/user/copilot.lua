-- ~/.config/nvim/lua/user/copilot.lua

require("copilot").setup({

  -- Disabilitiamo il pannello laterale
  panel = {
    enabled = false,
  },

  -- Suggerimenti inline
  suggestion = {
    enabled = true,
    auto_trigger = true,
    hide_during_completion = true,

    keymap = {
      accept = "<Tab>",
      accept_word = "<C-J>",
      accept_line = false,
      next = "<M-]>",
      prev = "<M-[>",
      dismiss = "<C-]>",
      toggle_auto_trigger = false,
    },
  },

  -- Next Edit Suggestions
  -- Per il primo test lasciamo NES disabilitato.
  nes = {
    enabled = false,
  },

  -- Utilizziamo il server nativo
  server = {
    type = "binary",
  },

})

