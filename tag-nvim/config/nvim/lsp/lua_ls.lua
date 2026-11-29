local root_markers = {
  '.emmyrc.json',
  '.luarc.json',
  '.luarc.jsonc',
  '.luacheckrc',
  '.stylua.toml',
  'stylua.toml',
  'selene.toml',
  'selene.yml',
}

return {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },
  root_markers = { root_markers, { '.git' } },
  settings = {
    Lua = {
      codeLens = { enable = true },
      hint = { enable = true, semicolon = 'Disable' },
      runtime = {
        version = 'LuaJIT',
        path = { 'lua/?.lua', 'lua/?/init.lua' },
      },
      workspace = {
        checkThirdParty = false,
        -- Make the server aware of Neovim runtime files (defines the `vim` global and its types)
        library = { vim.env.VIMRUNTIME },
      },
    },
  },
}
