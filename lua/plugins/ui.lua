local gh = require('vim-pack').gh

-- tiny-cmdline keeps the command line usable with cmdheight=0.
vim.pack.add { { src = gh 'rachartier/tiny-cmdline.nvim' } }

vim.o.cmdheight = 0
local tiny_cmdline = require 'tiny-cmdline'
tiny_cmdline.setup {
  native_types = {},
  title = {
    enabled = true,
  },
  on_reposition = tiny_cmdline.adapters.blink,
}

-- MsgArea has no background, so the inner window differed from the
-- border/padding; use the float background everywhere.
local function set_cmdline_hl()
  vim.api.nvim_set_hl(0, 'TinyCmdlineNormal', { link = 'NormalFloat' })
end
set_cmdline_hl()
vim.api.nvim_create_autocmd('ColorScheme', { callback = set_cmdline_hl })

require('mini.notify').setup {
  -- LSP progress is shown by config.progress via ui2 instead.
  lsp_progress = { enable = false },
}

local miniclue = require 'mini.clue'

miniclue.setup {
  triggers = {
    { mode = { 'n', 'x' }, keys = '<Leader>' },
    { mode = 'n', keys = '[' },
    { mode = 'n', keys = ']' },
    { mode = 'i', keys = '<C-x>' },
    { mode = { 'n', 'x' }, keys = 'g' },
    { mode = { 'n', 'x' }, keys = "'" },
    { mode = { 'n', 'x' }, keys = '`' },
    { mode = { 'n', 'x' }, keys = '"' },
    { mode = { 'i', 'c' }, keys = '<C-r>' },
    { mode = 'n', keys = '<C-w>' },
    { mode = { 'n', 'x' }, keys = 'z' },
  },
  clues = {
    { mode = { 'n', 'x' }, keys = '<Leader><Tab>', desc = '+tabs' },
    { mode = { 'n', 'x' }, keys = '<Leader>c', desc = '+code' },
    { mode = { 'n', 'x' }, keys = '<Leader>d', desc = '+debug' },
    { mode = { 'n', 'x' }, keys = '<Leader>dp', desc = '+profiler' },
    { mode = { 'n', 'x' }, keys = '<Leader>e', desc = '+edit' },
    { mode = { 'n', 'x' }, keys = '<Leader>f', desc = '+find' },
    { mode = { 'n', 'x' }, keys = '<Leader>g', desc = '+git' },
    { mode = { 'n', 'x' }, keys = '<Leader>gh', desc = '+hunks' },
    { mode = { 'n', 'x' }, keys = '<Leader>q', desc = '+quit/session' },
    { mode = { 'n', 'x' }, keys = '<Leader>s', desc = '+search' },
    { mode = { 'n', 'x' }, keys = '<Leader>u', desc = '+ui' },
    { mode = { 'n', 'x' }, keys = '<Leader>x', desc = '+diagnostics/quickfix' },
    { mode = 'n', keys = '<Leader>b', desc = '+buffer' },
    { mode = 'n', keys = '<Leader>w', desc = '+windows' },
    { mode = 'n', keys = ']C', desc = 'Next cursor' },
    { mode = 'n', keys = '[C', desc = 'Prev cursor' },
    miniclue.gen_clues.square_brackets(),
    miniclue.gen_clues.builtin_completion(),
    miniclue.gen_clues.g(),
    miniclue.gen_clues.marks(),
    miniclue.gen_clues.registers(),
    miniclue.gen_clues.windows(),
    miniclue.gen_clues.z(),
  },
  window = {
    delay = 300,
  },
}

package.preload['nvim-web-devicons'] = function()
  require('mini.icons').mock_nvim_web_devicons()
  return package.loaded['nvim-web-devicons']
end
