vim.g.autoformat = true
vim.g.snacks_animate = false
vim.g.markdown_recommended_style = 0

local opt = vim.opt

opt.autowrite = true
opt.completeopt = "menu,menuone,noselect"
opt.conceallevel = 2
opt.confirm = true
opt.cursorline = true
opt.expandtab = true
opt.fillchars = {
	foldopen = "",
	foldclose = "",
	fold = " ",
	foldsep = " ",
	diff = "╱",
	eob = " ",
}
opt.foldlevel = 99
opt.foldmethod = "indent"
opt.foldtext = ""
opt.formatoptions = "jcroqlnt"
opt.grepformat = "%f:%l:%c:%m"
opt.grepprg = "rg --vimgrep"
opt.ignorecase = true
opt.inccommand = "nosplit"
opt.jumpoptions = "view"
opt.laststatus = 3
opt.linebreak = true
opt.list = true
opt.listchars = { tab = "→ ", trail = "·", nbsp = "+" } -- inspired by vscode
opt.mouse = "a"
opt.number = true
opt.pumblend = 10
opt.pumheight = 10
opt.relativenumber = true
opt.ruler = false
opt.scrolloff = 4
opt.sessionoptions = {
	"buffers",
	"curdir",
	"tabpages",
	"winsize",
	"help",
	"globals",
	"skiprtp",
	"folds",
}
opt.shiftround = true
opt.shiftwidth = 2
opt.shortmess:append({
	W = true,
	I = true,
	c = true,
	C = true,
})
opt.showmode = false
opt.sidescrolloff = 8
opt.signcolumn = "yes"
opt.smartcase = true
opt.smartindent = true
opt.smoothscroll = true
opt.spelllang = { "en" }
opt.splitbelow = true
opt.splitkeep = "screen"
opt.splitright = true
opt.tabstop = 2
opt.termguicolors = true
opt.timeoutlen = 300
opt.undofile = true
opt.undolevels = 10000
opt.updatetime = 200
opt.virtualedit = "block"
opt.wildmode = "longest:full,full"
opt.winminwidth = 5
opt.wrap = false

-- Clipboard
local over_ssh = vim.env.SSH_CONNECTION ~= nil
local has_system_clipboard = vim.fn.has("mac") == 1
	or vim.env.DISPLAY ~= nil
	or vim.env.WAYLAND_DISPLAY ~= nil

if has_system_clipboard and not over_ssh then
	vim.o.clipboard = "unnamedplus"
elseif vim.env.TMUX then
	vim.o.clipboard = "unnamedplus"
	vim.g.clipboard = "tmux"
elseif vim.env.HERDR_ENV or vim.env.REX_BLOCK then
	-- Herdr and Rex accept OSC 52 writes but never answer OSC 52 reads, so
	-- g.clipboard = "osc52" would freeze every paste for 10s. Copy on yank only.
	local osc52_copy = require("vim.ui.clipboard.osc52").copy("+")
	vim.api.nvim_create_autocmd("TextYankPost", {
		callback = function()
			if vim.v.event.operator == "y" then
				osc52_copy(vim.v.event.regcontents, vim.v.event.regtype)
			end
		end,
	})
elseif over_ssh then
	vim.o.clipboard = "unnamedplus"
	vim.g.clipboard = "osc52"
end
