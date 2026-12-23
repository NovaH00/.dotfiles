local opt = vim.opt

opt.expandtab = true
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4

opt.number = true
opt.relativenumber = true
opt.clipboard = 'unnamedplus'
opt.cursorline = true

local osc52 = require('vim.ui.clipboard.osc52')
local paste_plus = vim.fn.executable('wl-paste') == 1 and { 'wl-paste', '--no-newline' } or osc52.paste('+')
local paste_star = vim.fn.executable('wl-paste') == 1 and { 'wl-paste', '--primary', '--no-newline' } or osc52.paste('*')

vim.g.clipboard = {
  name = 'OSC 52',
  copy = {
    ['+'] = osc52.copy('+'),
    ['*'] = osc52.copy('*'),
  },
  paste = {
    ['+'] = paste_plus,
    ['*'] = paste_star,
  },
}

opt.encoding = 'utf-8'
opt.fileencoding = 'utf-8'

opt.autoread = true
opt.scrolloff = 5
opt.sidescrolloff = 5
opt.list = true
opt.splitright = true
opt.equalalways = true

opt.conceallevel = 2
opt.foldmethod = 'indent'
opt.foldlevel = 99
opt.foldenable = true

opt.whichwrap:append('<>[]hl')
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true

vim.g.python3_host_prog = vim.fn.expand('~/.virtualenvs/neovim/bin/python3')
