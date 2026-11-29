vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      vim.cmd("TSUpdate")
    end
  end,
})

vim.pack.add({
  { src = "https://github.com/echasnovski/mini.align" },
  { src = "https://github.com/echasnovski/mini.indentscope" },
  { src = "https://github.com/tpope/vim-commentary" },
  { src = "https://github.com/pbrisbin/vim-mkdir" },
  { src = "https://github.com/christoomey/vim-tmux-navigator" },
  { src = "https://github.com/lewis6991/gitsigns.nvim" },

  -- Claude Code
  { src = "https://github.com/folke/snacks.nvim" },
  { src = "https://github.com/coder/claudecode.nvim" },

  -- Markdown
  { src = "https://github.com/echasnovski/mini.icons" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
  { src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" },

  -- Colorschemes
  { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
  { src = "https://github.com/folke/tokyonight.nvim" },
})

require('mini.align').setup()
require('mini.indentscope').setup()
require('mini.icons').setup()
require("nvim-treesitter").install({ "lua", "bash", "ruby", "terraform", "hcl", "yaml", "json", "html" })
