local profiles = {
  { path = '~/dev/chillax', dir = '~/.claude-vrabac' },
  { path = '~/dev/infinum', dir = '~/.claude-infinum' },
}

local cwd = vim.fn.getcwd()
local dir = vim.fn.expand('~/.claude-vrabac')
for _, p in ipairs(profiles) do
  local prefix = vim.fn.expand(p.path)
  if cwd == prefix or vim.startswith(cwd, prefix .. '/') then
    dir = vim.fn.expand(p.dir)
    break
  end
end

vim.env.CLAUDE_CONFIG_DIR = dir

-- vim-tmux-navigator only maps normal mode; add terminal-mode mappings scoped
-- to the Claude terminal window so <C-h/j/k/l> navigate instead of reaching Claude.
local function nav(key, cmd)
  return { key, function() vim.cmd(cmd) end, mode = 't', desc = cmd }
end

require('claudecode').setup({
  terminal_cmd = vim.fn.expand('~/.local/bin/claude'),
  terminal = {
    snacks_win_opts = {
      keys = {
        tmux_nav_left = nav('<C-h>', 'TmuxNavigateLeft'),
        tmux_nav_down = nav('<C-j>', 'TmuxNavigateDown'),
        tmux_nav_up = nav('<C-k>', 'TmuxNavigateUp'),
        tmux_nav_right = nav('<C-l>', 'TmuxNavigateRight'),
      },
    },
  },
})

vim.keymap.set('n','<leader>a', function() end, { desc = "AI/Claude Code" })
vim.keymap.set('n','<leader>ac', '<cmd>ClaudeCode<cr>', { desc = "Toggle Claude" })
vim.keymap.set('n','<leader>af', '<cmd>ClaudeCodeFocus<cr>', { desc = "Focus Claude" })
vim.keymap.set('n','<leader>ar', '<cmd>ClaudeCode --resume<cr>', { desc = "Resume Claude" })
vim.keymap.set('n','<leader>aC', '<cmd>ClaudeCode --continue<cr>', { desc = "Continue Claude" })
vim.keymap.set('n','<leader>am', '<cmd>ClaudeCodeSelectModel<cr>', { desc = "Select Claude model" })
vim.keymap.set('n','<leader>ab', '<cmd>ClaudeCodeAdd %<cr>', { desc = "Add current buffer" })
vim.keymap.set('v','<leader>as', '<cmd>ClaudeCodeSend<cr>', { desc = "Send to Claude" })
vim.keymap.set('v','<leader>aa', '<cmd>ClaudeCodeDiffAccept<cr>', { desc = "Accept diff" })
vim.keymap.set('v','<leader>dd', '<cmd>ClaudeCodeDiffDeny<cr>', { desc = "Deny diff" })
