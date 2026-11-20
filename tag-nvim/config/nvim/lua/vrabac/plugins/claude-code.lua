return {
  "coder/claudecode.nvim",
  dependencies = { "folke/snacks.nvim" },
  config = function()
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
      terminal_cmd = '~/.local/bin/claude',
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
  end,
  keys = {
    { "<leader>a", nil, desc = "AI/Claude Code" },
    { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
    { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
    { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
    { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
    { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
    { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
    { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
    { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
    {
      "<leader>as",
      "<cmd>ClaudeCodeTreeAdd<cr>",
      desc = "Add file",
      ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw" },
    },
    -- Diff management
    { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
    { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
  },
}
