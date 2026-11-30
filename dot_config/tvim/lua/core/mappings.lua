-- All keymaps live here.
--   * global maps run when this module is required (core/init.lua)
--   * M.lsp(bufnr) holds the buffer-local LSP maps; configs/lsp.lua calls it
--     from LspAttach
-- Plugin-specific keymaps use <cmd> or a lazy require so they work with
-- lazy-loading.
local M = {}
local map = vim.keymap.set

---------------------------------------------------------------------------
-- General
---------------------------------------------------------------------------
map("i", "<C-b>", "<ESC>^i", { desc = "move beginning of line" })
map("i", "<C-e>", "<End>", { desc = "move end of line" })
map("i", "<C-h>", "<Left>", { desc = "move left" })
map("i", "<C-l>", "<Right>", { desc = "move right" })
map("i", "<C-j>", "<Down>", { desc = "move down" })
map("i", "<C-k>", "<Up>", { desc = "move up" })

map("n", "<C-h>", "<C-w>h", { desc = "switch window left" })
map("n", "<C-l>", "<C-w>l", { desc = "switch window right" })
map("n", "<C-j>", "<C-w>j", { desc = "switch window down" })
map("n", "<C-k>", "<C-w>k", { desc = "switch window up" })

map("n", "<Esc>", "<cmd>noh<CR>", { desc = "general clear highlights" })

map("n", "<C-s>", "<cmd>w<CR>", { desc = "general save file" })
map("n", "<C-c>", "<cmd>%y+<CR>", { desc = "general copy whole file" })

map("n", "<leader>n", "<cmd>set nu!<CR>", { desc = "toggle line number" })
map("n", "<leader>rn", "<cmd>set rnu!<CR>", { desc = "toggle relative number" })

map({ "n", "x" }, "<leader>fm", function()
  require("conform").format { lsp_fallback = true }
end, { desc = "general format file" })

-- Aggressive variant: formatters that may change semantics (RuboCop -A).
-- Filetypes without an entry here behave like <leader>fm.
local aggressive_formatters = { ruby = { "rubocop_unsafe" } }
map({ "n", "x" }, "<leader>fM", function()
  require("conform").format { lsp_fallback = true, formatters = aggressive_formatters[vim.bo.filetype] }
end, { desc = "general format file (aggressive)" })

-- global lsp mappings
map("n", "<leader>ds", "<cmd>Telescope diagnostics bufnr=0<CR>", { desc = "Diagnostics (buffer)" })
map("n", "<leader>dS", "<cmd>Telescope diagnostics<CR>", { desc = "Diagnostics (workspace)" })

-- buffers (bufferline)
map("n", "<tab>", "<cmd>BufferLineCycleNext<CR>", { desc = "buffer goto next" })
map("n", "<S-tab>", "<cmd>BufferLineCyclePrev<CR>", { desc = "buffer goto prev" })
map("n", "]b", "<cmd>BufferLineCycleNext<CR>", { desc = "buffer goto next" })
map("n", "[b", "<cmd>BufferLineCyclePrev<CR>", { desc = "buffer goto prev" })

map("n", "<leader>x", function()
  local buf = vim.api.nvim_get_current_buf()
  local listed = vim.tbl_filter(function(b)
    return vim.bo[b].buflisted
  end, vim.api.nvim_list_bufs())
  if #listed > 1 then
    vim.cmd "BufferLineCyclePrev"
  end
  vim.cmd("confirm bdelete " .. buf)
end, { desc = "buffer close" })

map("n", "<leader>bx", "<cmd>BufferLineCloseOthers<CR>", { desc = "Close all buffers except current one" })

-- Comment (builtin gc operator)
map("n", "<leader>/", "gcc", { desc = "toggle comment", remap = true })
map("v", "<leader>/", "gc", { desc = "toggle comment", remap = true })

-- nvimtree
map("n", "<C-n>", "<cmd>NvimTreeToggle<CR>", { desc = "nvimtree toggle window" })
map("n", "<leader>e", "<cmd>NvimTreeFocus<CR>", { desc = "nvimtree focus window" })

-- telescope
map("n", "<leader>fw", "<cmd>Telescope live_grep<CR>", { desc = "telescope live grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "telescope find buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "telescope help page" })
map("n", "<leader>ma", "<cmd>Telescope marks<CR>", { desc = "telescope find marks" })
map("n", "<leader>fo", "<cmd>Telescope oldfiles<CR>", { desc = "telescope find oldfiles" })
map("n", "<leader>fz", "<cmd>Telescope current_buffer_fuzzy_find<CR>", { desc = "telescope find in current buffer" })
map("n", "<leader>cm", "<cmd>Telescope git_commits<CR>", { desc = "telescope git commits" })
map("n", "<leader>gt", "<cmd>Telescope git_status<CR>", { desc = "telescope git status" })
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "telescope find files" })
map(
  "n",
  "<leader>fa",
  "<cmd>Telescope find_files follow=true no_ignore=true hidden=true<CR>",
  { desc = "telescope find all files" }
)

-- markdown preview (vellum)
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function(event)
    map("n", "<leader>mp", "<cmd>Vellum<CR>", { buffer = event.buf, desc = "Vellum preview" })
  end,
})

-- terminal (toggleterm)
map("t", "<C-x>", "<C-\\><C-N>", { desc = "terminal escape terminal mode" })

map("n", "<leader>h", "<cmd>ToggleTerm direction=horizontal<CR>", { desc = "terminal new horizontal term" })
map("n", "<leader>v", "<cmd>ToggleTerm direction=vertical<CR>", { desc = "terminal new vertical term" })

-- toggleable terminals; ids keep the three terminals independent
-- NOTE: Alt chords do not reach Neovim while Ghostty's macos-option-as-alt is off.
map({ "n", "t" }, "<A-v>", "<cmd>2ToggleTerm direction=vertical<CR>", { desc = "terminal toggleable vertical term" })
map({ "n", "t" }, "<A-h>", "<cmd>3ToggleTerm direction=horizontal<CR>", { desc = "terminal toggleable horizontal term" })
map({ "n", "t" }, "<A-i>", "<cmd>4ToggleTerm direction=float<CR>", { desc = "terminal toggle floating term" })

-- whichkey
map("n", "<leader>wK", "<cmd>WhichKey <CR>", { desc = "whichkey all keymaps" })
map("n", "<leader>wk", function()
  vim.cmd("WhichKey " .. vim.fn.input "WhichKey: ")
end, { desc = "whichkey query lookup" })

---------------------------------------------------------------------------
-- Personal mappings
---------------------------------------------------------------------------

-- general
map("i", "jj", "<ESC>")
map("n", "<leader>q", function()
  local windows = vim.tbl_filter(function(win)
    return vim.fn.win_gettype(win) ~= "popup"
  end, vim.api.nvim_tabpage_list_wins(0))
  local editor_and_tree = #windows == 2 and vim.iter(windows):any(function(win)
    return vim.bo[vim.api.nvim_win_get_buf(win)].filetype == "NvimTree"
  end)
  if editor_and_tree and vim.fn.win_gettype() ~= "popup" then
    return #vim.api.nvim_list_tabpages() == 1 and "<cmd>qall<CR>" or "<cmd>tabclose<CR>"
  end
  return "<cmd>q<CR>"
end, { desc = "Quit", expr = true })
map("n", "<leader>Q", ":qa<CR>", { desc = "Quit all" })
map("n", "|", "<Cmd>vsplit<CR>", { desc = "Vertical Split" })
map("n", "\\", "<Cmd>split<CR>", { desc = "Horizontal Split" })

map("n", "<leader>tt", function()
  require("core.theme").toggle_transparency()
end, { desc = "Toggle Background Transparency" })

-- Movement enhancements
map("n", "<S-l>", "$")
map("n", "<S-h>", "^")

-- lazy plugin manager
map("n", "<leader>pi", function()
  require("lazy").install()
end, { desc = "Install Plugin" })

-- mason installer
map("n", "<leader>pm", "<cmd>Mason<CR>", { desc = "Open Mason Installer" })

-- lazygit
map("n", "<leader>gg", "<cmd>LazyGit<CR>", { desc = "LazyGit" })

-- lazydocker
map("n", "<leader>ld", "<cmd>Lazydocker<CR>", { desc = "LazyDocker" })

-- telescope: command picker
map("n", "<leader>fc", function()
  local dropdown = require("telescope.themes").get_dropdown {
    previewer = false,
    layout_config = { width = 0.5, height = 0.6 },
    prompt_title = "Commands",
  }
  local displayer = require("telescope.pickers.entry_display").create {
    separator = " ",
    items = {
      { width = 0.35 },
      { remaining = true },
    },
  }

  dropdown.entry_maker = function(entry)
    local desc = (entry.definition or ""):gsub("\n", " ")
    return {
      value = entry,
      ordinal = entry.name .. " " .. desc,
      display = function()
        return displayer {
          { entry.name, "TelescopeResultsIdentifier" },
          desc,
        }
      end,
    }
  end

  require("telescope.builtin").commands(dropdown)
end, { desc = "Find & run Vim command" })

-- gitsigns: jump between changed hunks (falls back to ]c / [c in diff mode)
map("n", "]g", function()
  if vim.wo.diff then
    vim.cmd.normal { "]c", bang = true }
  else
    require("gitsigns").nav_hunk "next"
  end
end, { desc = "Next git hunk" })
map("n", "[g", function()
  if vim.wo.diff then
    vim.cmd.normal { "[c", bang = true }
  else
    require("gitsigns").nav_hunk "prev"
  end
end, { desc = "Prev git hunk" })

-- diffview
map("n", "<leader>gdo", "<cmd>DiffviewOpen<CR>", { desc = "DiffviewOpen" })
map("n", "<leader>gdc", "<cmd>DiffviewClose<CR>", { desc = "DiffviewClose" })
map("n", "<leader>gdb", "<cmd>DiffviewFileHistory<CR>", { desc = "Diffview on current branch" })
map("n", "<leader>gdf", "<cmd>DiffviewFileHistory %<CR>", { desc = "Diffview on current file" })
map("n", "<leader>gdm", "<cmd>BranchDiff<CR>", { desc = "Diff this branch against main" })
map("n", "<leader>gdl", "<cmd>BranchLog<CR>", { desc = "Commits on this branch" })

-- neotest
map("n", "<leader>nr", "<Cmd>lua require('neotest').run.run()<CR>", { desc = "Run the nearest test" })
map("n", "<leader>nf", "<Cmd>lua require('neotest').run.run(vim.fn.expand('%'))<CR>",
  { desc = "Run the tests of current file" })
map("n", "<leader>nR", "<Cmd>lua require('neotest').run.run(vim.fn.getcwd())<CR>", { desc = "Run all tests" })
map("n", "<leader>nS", "<Cmd>lua require('neotest').stop()<CR>", { desc = "Stop the tests" })
map("n", "<leader>no", "<Cmd>lua require('neotest').output.open({ enter = true })<CR>", { desc = "Open output" })
map("n", "<leader>ns", "<Cmd>lua require('neotest').summary.toggle()<CR>", { desc = "Open summary" })

-- RSpec commands
map("n", "<leader>rn", ":RSpecNearest<CR>", { desc = "Run nearest spec", silent = true })
map("n", "<leader>rf", ":RSpecCurrentFile<CR>", { desc = "Run current file spec", silent = true })
map("n", "<leader>rr", ":RSpecRerun<CR>", { desc = "Rerun spec", silent = true })
map("n", "<leader>rF", ":RSpecOnlyFailures<CR>", { desc = "Run only failed spec", silent = true })
map("n", "<leader>rs", ":RSpecShowLastResult<CR>", { desc = "Show spec results", silent = true })

-- Flutter (flutter-tools)
map("n", "<leader>Fr", "<cmd>FlutterRun<CR>", { desc = "Flutter run (via dap)" })
map("n", "<leader>FR", "<cmd>FlutterRestart<CR>", { desc = "Flutter hot restart" })
map("n", "<leader>Fh", "<cmd>FlutterReload<CR>", { desc = "Flutter hot reload" })
map("n", "<leader>Fq", "<cmd>FlutterQuit<CR>", { desc = "Flutter quit" })
map("n", "<leader>Fd", "<cmd>FlutterDevices<CR>", { desc = "Flutter devices" })
map("n", "<leader>Fe", "<cmd>FlutterEmulators<CR>", { desc = "Flutter emulators" })
map("n", "<leader>Fo", "<cmd>FlutterOutlineToggle<CR>", { desc = "Flutter widget outline" })
map("n", "<leader>Fl", "<cmd>FlutterLogToggle<CR>", { desc = "Flutter log" })
map("n", "<leader>Ft", "<cmd>FlutterDevTools<CR>", { desc = "Flutter DevTools" })
map("n", "<leader>Fp", "<cmd>FlutterPubGet<CR>", { desc = "Flutter pub get" })
map("n", "<leader>FL", "<cmd>FlutterLspRestart<CR>", { desc = "Flutter LSP restart" })

-- dial.nvim
map("n", "<C-a>", function()
  require("dial.map").manipulate("increment", "normal")
end, { desc = "Increment number under cursor" })
map("n", "<C-x>", function()
  require("dial.map").manipulate("decrement", "normal")
end, { desc = "Decrement number under cursor" })
map("v", "<C-a>", function()
  require("dial.map").manipulate("increment", "visual")
end, { desc = "Increment number under visual" })
map("v", "<C-x>", function()
  require("dial.map").manipulate("decrement", "visual")
end, { desc = "Decrement number under visual" })

-- treesj
map("n", "<leader>mt", "<cmd>TSJToggle<CR>", { desc = "Toggle split/join (treesj)" })

-- dap
map("n", "<F5>", ":lua require'dap'.continue()<CR>",
  { silent = true, desc = "Continue debugging or start if not started" })
map("n", "<F9>", ":lua require'dap'.step_into()<CR>", { silent = true, desc = "Step into the function call" })
map("n", "<F10>", ":lua require'dap'.step_over()<CR>", { silent = true, desc = "Step over the current line of code" })
map("n", "<F12>", ":lua require'dap'.step_out()<CR>", { silent = true, desc = "Step out of the current function" })

map("n", "<leader>b", ":lua require'dap'.toggle_breakpoint()<CR>",
  { silent = true, desc = "Toggle breakpoint at the current line" })
map("n", "<leader>bu", ":lua require'dap'.clear_breakpoints()<CR>", { silent = true, desc = "Clear all breakpoints" })
map("n", "<leader>bc", ":lua require'dap'.set_breakpoint(vim.fn.input('Breakpoint condition: '))<CR>",
  { silent = true, desc = "Set a breakpoint with a condition" })
map("n", "<leader>l", ":lua require'dap'.set_breakpoint(nil, nil, vim.fn.input('Log point message: '))<CR>",
  { silent = true, desc = "Set a log point" })

-- dap-ui
map("n", "<leader>d", ":lua require'dapui'.toggle()<CR>", { silent = true, desc = "Toggle dap-ui" })

-- ZenMode
map("n", "<leader>zz", ":ZenMode<CR>", { desc = "ZenMode" })

-- Paste without yanking in visual mode
map("x", "p", '"_dP', { desc = "Paste without yanking", silent = true })

-- Bookmarks
-- NOTE: In BookmarksGoto telescope picker, <C-d> deletes the selected bookmark
map("n", "mm", "<cmd>BookmarksMark<CR>", { desc = "Toggle bookmark" })
map("n", "mo", "<cmd>BookmarksGoto<CR>", { desc = "Go to bookmark" })
map("n", "mc", "<cmd>BookmarksCommands<CR>", { desc = "Bookmark commands" })
map("n", "mn", "<cmd>BookmarksGotoNext<CR>", { desc = "Next bookmark" })
map("n", "mp", "<cmd>BookmarksGotoPrev<CR>", { desc = "Prev bookmark" })
map("n", "ml", "<cmd>BookmarksLists<CR>", { desc = "Bookmark lists" })
map("n", "mt", "<cmd>BookmarksTree<CR>", { desc = "Bookmark tree view" })

---------------------------------------------------------------------------
-- LSP (buffer-local, set on LspAttach)
---------------------------------------------------------------------------
-- Navigation goes through Telescope: direct jump for a single result, picker
-- with preview for several. gD stays native (Telescope has no declaration
-- picker). grr / gri / grt override Neovim's quickfix defaults.
---@param bufnr integer
function M.lsp(bufnr)
  local function opts(desc)
    return { buffer = bufnr, desc = "LSP " .. desc }
  end

  map("n", "gD", vim.lsp.buf.declaration, opts "Go to declaration")
  map("n", "gd", "<cmd>Telescope lsp_definitions<CR>", opts "Go to definition")
  map("n", "grr", "<cmd>Telescope lsp_references<CR>", opts "References")
  map("n", "gri", "<cmd>Telescope lsp_implementations<CR>", opts "Implementations")
  map("n", "grt", "<cmd>Telescope lsp_type_definitions<CR>", opts "Type definitions")
  map("n", "<leader>D", "<cmd>Telescope lsp_type_definitions<CR>", opts "Go to type definition")
  map("n", "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>", opts "Document symbols")
  map("n", "<leader>fS", "<cmd>Telescope lsp_dynamic_workspace_symbols<CR>", opts "Workspace symbols")

  map("n", "K", vim.lsp.buf.hover, opts "Show hover")
  map("n", "<leader>ra", vim.lsp.buf.rename, opts "Rename")
  map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, opts "Code action")

  map("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, opts "Add workspace folder")
  map("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, opts "Remove workspace folder")
  map("n", "<leader>wl", function()
    print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
  end, opts "List workspace folders")
end

return M
