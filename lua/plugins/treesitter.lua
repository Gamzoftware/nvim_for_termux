return {
	{
		"nvim-treesitter/nvim-treesitter",

		branch = "main",
		lazy = false,
		build = ":TSUpdate",

		dependencies = {
			"neovim-treesitter/treesitter-parser-registry",
		},

		config = function()
			require("nvim-treesitter").setup({
				install_dir = vim.fn.stdpath("data") .. "/site",
			})
			local tables = require("components.tables")
			local lang_pattern = {
				"php",
				"python",
				"rust",
				"javascript",
				"typescript",
				"sql",
				"bash",
				"dart",
				"lua",
				"html",
				"css",
				"json",
			}
			require("nvim-treesitter").install(lang_pattern)

			vim.api.nvim_create_autocmd("FileType", {
				pattern = tables.tables_concat(lang_pattern, {
					"py",
					"rs",
					"js",
					"javascriptreact",
					"ts",
					"typescriptreact",
					"sh",
				}),

				callback = function()
					vim.treesitter.start()
				end,
			})
		end,
	},
}
