local snacks = require('snacks')
snacks.setup({
  picker = {
    win = {
      input = {
        keys = {
          ["<c-x>"] = { "edit_split", mode = { "i", "n" } },
          ["<c-v>"] = { "edit_vsplit", mode = { "i", "n" } },
        }
      }
    },
    sources = {
      -- buffers maps <c-x> to bufdelete, and smart (buffers+recent+files) inherits it
      buffers = {
        win = { input = { keys = { ["<c-x>"] = { "edit_split", mode = { "i", "n" } } } } },
      },
    },
  }
})

vim.keymap.set('n', '<C-p>', function() snacks.picker.smart() end, { desc = "Find files" })
vim.keymap.set('n', '<C-f>', function() snacks.picker.grep() end, { desc = "Live Grep" })
