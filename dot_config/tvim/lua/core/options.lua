local opt = vim.opt
local o = vim.o
local g = vim.g

o.laststatus = 3 -- global statusline (lualine globalstatus)
o.showmode = false
o.splitkeep = "screen"

-- Keep the register type for local puts and avoid waiting for OSC 52 reads.
local osc52 = require "vim.ui.clipboard.osc52"
local clipboard = { name = "OSC 52", copy = {}, paste = {} }
for _, register in ipairs { "+", "*" } do
  local send = osc52.copy(register)
  local contents
  clipboard.copy[register] = function(lines, regtype)
    contents = { lines, regtype }
    send(lines)
  end
  clipboard.paste[register] = function()
    return contents or { vim.fn.getreg("", 1, true), vim.fn.getregtype("") }
  end
end
g.clipboard = clipboard
o.clipboard = "unnamedplus"
o.cursorline = true
o.cursorlineopt = "number"

-- Indenting
o.expandtab = true
o.shiftwidth = 2
o.smartindent = true
o.tabstop = 2
o.softtabstop = 2

opt.fillchars = { eob = " " }
o.ignorecase = true
o.smartcase = true

-- Numbers
o.number = true
o.numberwidth = 2
o.ruler = false

-- disable nvim intro
opt.shortmess:append "sI"

o.signcolumn = "yes"
o.splitbelow = true
o.splitright = true
o.timeoutlen = 400
o.undofile = true

-- interval for writing swap file to disk, also used by gitsigns
o.updatetime = 250

-- go to previous/next line with h,l,left arrow and right arrow
-- when cursor reaches end/beginning of line
opt.whichwrap:append "<>[]hl"

-- nvim-ufo: open files with all folds expanded
o.foldlevel = 99
o.foldlevelstart = 99

-- disable some default providers
g.loaded_node_provider = 0
g.loaded_python3_provider = 0
g.loaded_perl_provider = 0
g.loaded_ruby_provider = 0

-- add binaries installed by mason.nvim to PATH (mason itself is lazy-loaded)
vim.env.PATH = vim.fn.stdpath "data" .. "/mason/bin:" .. vim.env.PATH
