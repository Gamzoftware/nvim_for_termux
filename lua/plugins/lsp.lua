return {
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
		},

		config = function()
			require("mason").setup()

			require("mason-lspconfig").setup({
				ensure_installed = {
					"intelephense",
					"ts_ls",
					"pyright",
					"bashls",
					"dartls",
					"sqlls",
				},

				automatic_enable = false,
			})

			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			vim.lsp.config("*", {
				capabilities = capabilities,
			})

			-- PHP
			vim.lsp.enable("intelephense")

			-- JavaScript / TypeScript
			vim.lsp.enable("ts_ls")

			-- Python
			vim.lsp.enable("pyright")

			-- Rust
			vim.lsp.enable("rust_analyzer")

			-- Lua
			vim.lsp.enable("lua_ls")

			-- Bash
			vim.lsp.enable("bashls")

			-- Dart / Flutter
			vim.lsp.enable("dartls")

			-- Sql
			vim.lsp.enable("sqlls")
		end,
	},
}
