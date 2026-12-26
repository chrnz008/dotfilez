vim.g.mapleader = " "
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"
vim.opt.fillchars = "msgsep:┈"
vim.o.guicursor = "r-cr:hor20" --using opt messing append?
vim.opt.ignorecase = true
vim.opt.laststatus = 0
vim.opt.listchars:append("tab:› ")
vim.opt.shiftwidth = 4
vim.opt.smartcase = true
vim.opt.smartindent = true
vim.opt.swapfile = false
vim.opt.tabstop = 4
vim.opt.title = true
vim.opt.wrap = false

--key-mapping
-- vim.keymap.set('n', '<Esc><Esc>', vim.cmd.nohlsearch) --use CTRL-L instead
vim.keymap.set('n', '<leader>w', vim.cmd.update)
vim.keymap.set('n', '<leader>te', ':tabe<Space>')
vim.keymap.set('n', '<leader>bs', '<Cmd>ls<CR>:b<Space>')
vim.keymap.set('n', '<leader>bd', vim.cmd.bdelete)
vim.keymap.set('n', '<leader>y', '<Cmd>%y+<CR>')
vim.keymap.set('x', '<leader>y', '"+y')

--cmdline
vim.cmd([[
	cnoremap <expr> <C-P> wildmenumode() ? '<C-P>' : '<Up>'
	cnoremap <expr> <C-N> wildmenumode() ? '<C-N>' : '<Down>'
]])
vim.keymap.set('c', '<C-A>', '<Home>')
vim.keymap.set('c', '<C-X><C-A>', '<C-A>')
vim.keymap.set('c', '<C-B>', '<Left>')
vim.keymap.set('c', '<C-D>', '<Del>')
vim.keymap.set('c', '<C-X><C-D>', '<C-D>')
vim.keymap.set('c', '<C-F>', '<Right>')
vim.keymap.set('c', '<C-X><C-F>', '<C-F>')
-- vim.keymap.set('c', '<C-K>', '<C-E><C-U>') --try <C-E><C-U>ing
vim.keymap.set('c', '<A-b>', '<C-Left>')
vim.keymap.set('c', '<A-f>', '<C-Right>')
vim.keymap.set('c', '<A-d>', '<C-Right><C-w>')

-- vim.keymap.set('t', '>', '')
-- vim.keymap.set('t', '<c-w>', '')

--zed
local tognum = function()
	vim.o.number = not vim.o.number
	vim.o.relativenumber = not vim.o.relativenumber
end

vim.keymap.set('n', '<c-;>', tognum)     -- <c-w> neovide only
vim.keymap.set('n', '<leader>;', tognum) -- <c-w> neovide only

local sort = function()
	vim.cmd("'[,']sort")
end
vim.o.operatorfunc = sort

require('vim._core.ui2').enable()

--halfbaked
local function apply_highlights()
	local coloname = vim.g.colors_name
	local hi = vim.api.nvim_set_hl
	-- global overrides
	hi(0, "VertSplit", { bg = "NONE" })
	hi(0, "MsgSeparator", { bg = "NONE" })
	if coloname == 'quiet' then
		--this are stripped see https://github.com/neutaaaaan/monosvkem
		--opend a issue for cursors
		--monosvkem
		local normal = { bg = "#181818", fg = "#dadada" }
		if vim.o.background == "dark" then
			hi(0, "Comment", { fg = "#c0c000" })
			hi(0, "ColorColumn", { bg = "#55392C" })
			hi(0, "Cursor", { fg = normal.fg, bg = normal.bg })
			hi(0, "CursorLineNr", { fg = "#20bbfc", bg = normal.bg, cterm = {} })
			hi(0, "Normal", { bg = normal.bg, cterm = {} })
			hi(0, "NormalFloat", { bg = "NvimDarkGrey1" })
			hi(0, "StatusLine", { fg = "#a8a8a8", bg = "#2c2c2c", bold = true })
			hi(0, "StatusLineNC", { fg = "#636363", bg = "#222222" })
			hi(0, "WildMenu", { fg = "#00afff", bg = normal.bg })
			hi(0, "String", { fg = "#5688af", bg = normal.bg, cterm = {} })
			hi(0, "Type", { fg = "#8b7355" }) -- burlywood4
			hi(0, "Special", { fg = "#d02b61", bg = "NONE", cterm = {} })
			hi(0, "Delimiter", { fg = "NONE" }) -- subgroup of Special
			hi(0, "TitleBar", { bg = "#303030" }) --neovide?? TODO
		else
			-- TODO
			hi(0, "Cursor", { fg = normal.bg, bg = "#d7d7d7" })
			hi(0, "CursorLineNr", { fg = "#080808", bg = "#d7d7d7", cterm = {} })
			hi(0, "Special", { fg = "#aa053b", bg = "NONE", cterm = {} })
			hi(0, "String", { fg = "#0056b7", bg = "#d7d7d7", cterm = {} })
			hi(0, "StatusLine", { bold = true, fg = "#eeeeee", bg = "#626262", cterm = {} })
		end
	elseif coloname == 'default' then
		if vim.o.bg == 'dark' then
			hi(0, "Normal", { bg = "#181818" })
			hi(0, "Tabline", { link = "StatusLineNC" })
			hi(0, "TablineFill", { link = "Normal" })
			-- hi(0, "TablineSel", { bold = true, fg = "NvimLightGrey2", bg = "NvimDarkGrey4" })
			hi(0, "TablineSel", { link = "StatusLine" })
		end
	elseif coloname == "slate" then
		hi(0, "CurSearch", { link = "IncSearch" })
		hi(0, "TablineFill", { link = "Normal" })
	end
	hi(0, "Added", { fg = "LimeGreen" })
	hi(0, "Changed", { fg = "DodgerBlue" })
	hi(0, "Removed", { fg = "Red" })
end
--apply whenever theme changed
vim.api.nvim_create_autocmd("ColorScheme", {
	pattern = "*",
	callback = apply_highlights
})
vim.cmd.colorscheme("quiet")

--cavemens
--autopairs
vim.keymap.set('i', '(<CR>', '(<CR>)<Esc>O')
vim.keymap.set('i', '[<CR>', '[<CR>]<Esc>O')
vim.keymap.set('i', '{<CR>', '{<CR>}<Esc>O')
vim.keymap.set('i', '[;', '[<CR>];<Esc>O')
vim.keymap.set('i', '{;', '{<CR>};<Esc>O')

--misc
vim.api.nvim_create_autocmd("TermOpen", {
	pattern = "*",
	command = "startinsert"
})

if vim.fn.executable("yazi") then
	-- vim.g.loaded_netrw = 0 -- TODO netrw is not loaded anymore
	-- vim.g.loaded_netrwPlugin = 0
else
	vim.keymap.set("n", "<leader>e", "<Plug>(nvim-dir-up)")
end

vim.pack.add({

	'https://github.com/neovim/nvim-lspconfig',
	'https://github.com/Konfekt/filepicker.vim', -- trying dir.lua
	'https://github.com/chrnz008/gruber.vim',
	'https://github.com/tpope/vim-surround',
	'https://github.com/lewis6991/gitsigns.nvim',

})

vim.cmd.packadd("nohlsearch")

if vim.fn.has("win32") == 1 then
	vim.opt.guifont = "consolas:h12"
end

--neovide
if vim.g.neovide then
	-- vim.g.neovide_cursor_animation_length = 0.15
	vim.g.neovide_floating_corner_radius = 0.2
	vim.g.neovide_hide_mouse_when_typing = true
	-- vim.g.neovide_padding_bottom = 3
	vim.g.neovide_padding_left = 3
	vim.g.neovide_padding_right = 3
	vim.g.neovide_padding_top = 3
	-- vim.g.neovide_text_contrast = 0.1 --alacritty
	-- vim.g.neovide_text_gamma = 0.8
	vim.o.linespace = 0
	vim.keymap.set('n', '<F11>', function()
		vim.g.neovide_fullscreen = not vim.g.neovide_fullscreen
	end)
	local change_scale_factor = function(delta)
		return function()
			vim.g.neovide_scale_factor = vim.g.neovide_scale_factor * delta
		end
	end
	vim.keymap.set("n", "<C-0>", function()
		vim.g.neovide_scale_factor = 1
	end)
	vim.keymap.set("n", "<C-->", change_scale_factor(1 / 1.25))
	vim.keymap.set("n", "<C-=>", change_scale_factor(1.25))
	vim.opt.guicursor:append("o:hor50")
end

--plug spec

--enable-lsp-server
vim.lsp.enable({ 'clangd', 'lua_ls', 'rust_analyzer' }) --mason-lspconfig

vim.keymap.set('n', 'grf', vim.lsp.buf.format)          --or use gq
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			-- diagnostics = { globals = { "vim" } },
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true)
			}
		}
	},
})

-- autocompletion
vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(ev)
		local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
		if client:supports_method('textDocument/completion') then
			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = false })
		end
	end,
})

vim.lsp.document_color.enable(true, nil, { style = '●' })
-- vim.lsp.inlay_hint.enable(true)

-- vim.diagnostic.config({
-- 	virtual_lines = true
-- 	virtual_lines = {
-- 	Only show virtual line diagnostics for the current cursor line
-- 	current_line = true
-- 	}
-- })


vim.g.no_filepicker_maps = 1 -- unmap the default
vim.keymap.set('n', '<leader>e', '<Plug>(FilePicker)')

-- TODO the buffer local omnifunc is getting overrided by syntax
vim.go.completefunc=vim.lsp.omnifunc -- not working
