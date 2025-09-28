-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
require("lazy").setup({
	spec = {
		-- import your plugins
		{
			require("plugins.auto-session"),
			require("plugins.nvim-web-devicons"),
			require("plugins.nvim-tree"),
			require("plugins.mini"),
			require("plugins.which-key"),
			require("plugins.rainbow-delimiters"),
			require("plugins.autopairs"),
			require("plugins.bufferline"),
			require("plugins.nvim-treesitter"),
			require("plugins.todo-comments"),
			require("plugins.telescope"),
			require("plugins.conform"),
			require("plugins.lazydev"),
			require("plugins.blink"),
			require("plugins.lint"),
			require("plugins.mason-lspconfig"),
			require("plugins.lspconfig"),
			require("plugins.indent-blankline"),
			require("plugins.render-markdown"),
		},
	},
	-- Configure any other settings here. See the documentation for more details.
	-- colorscheme that will be used when installing plugins.
	install = { colorscheme = { "habamax" } },
	-- automatically check for plugin updates
	checker = { enabled = true },
})
