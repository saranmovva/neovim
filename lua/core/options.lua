local o = vim.o

-- Mason tools (tree-sitter CLI, formatters) must be on PATH before plugins build/load
vim.env.PATH = vim.fn.stdpath("data") .. "/mason/bin:" .. vim.env.PATH

-- Indentation
o.tabstop = 4
o.shiftwidth = 4
o.expandtab = false

-- UI
o.number = true
o.relativenumber = true
o.numberwidth = 4
o.signcolumn = "yes:2"
o.cursorline = true
o.winborder = "rounded" -- every float (hover, signature, lsp docs) gets a rounded border
o.termguicolors = true
o.scrolloff = 8
o.wrap = false
o.splitright = true
o.splitbelow = true
o.splitkeep = "screen"  -- don't shift buffer text when sidebars/splits open or close
o.equalalways = false   -- don't resize every window when one closes (neo-tree, aerial, Claude)

-- Behaviour
o.clipboard = "unnamedplus"
o.ignorecase = true
o.smartcase = true
o.undofile = true
o.swapfile = false
o.updatetime = 250

-- Folding (treesitter by default; LspAttach switches to LSP folds)
o.foldmethod = "expr"
o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
o.foldlevel = 99
o.foldlevelstart = 99
o.foldenable = true
o.foldtext = ""

vim.diagnostic.config({
	virtual_text = { prefix = "●", spacing = 2 },
	severity_sort = true,
	update_in_insert = false,
	float = { source = "always", border = "rounded" },
	jump = { float = true }, -- ]d / [d open the diagnostic float
})
