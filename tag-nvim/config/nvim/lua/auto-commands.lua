vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  desc = "Spell check text-like file types",
  group = vim.api.nvim_create_augroup("spell", { clear = true }),
  pattern = { "gitcommit", "markdown" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.spell = true
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "lua", "sh", "bash", "ruby", "terraform", "hcl", "yaml", "json" },
  callback = function()
    vim.treesitter.start()                                                -- highlighting
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"     -- indent (experimental)
  end,
})
