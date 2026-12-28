local lsps = {
	"lua_ls",
	"rust_analyzer",
	"clangd",
	"stylua",
	"tsserver",
	"html",
	"eslint",
	"tsserver",
	"roslyn-language-server",
	"html-lsp",
	"tailwindcss-language-server",
	"css-lsp",
	"typescript-language-server",
	"eslint-lsp",
	"tailwindcss-language-server",
	"neocmake",
	"svelte",
	"basedpyright",
}

return {
	"mason-org/mason-lspconfig.nvim",
	lazy = false,
	config = function()
		local capabilities = require("cmp_nvim_lsp").default_capabilities()

		for _, v in ipairs(lsps) do
			vim.lsp.config(v, { capabilities = capabilities })
			vim.lsp.enable(v)
		end

		vim.lsp.config("basedpyright", {
			capabilities = capabilities,
			settings = {
				basedpyright = {
					analysis = {
						typeCheckingMode = "basic",
					},
				},
			},
		})

		vim.diagnostic.config({ virtual_text = true, update_in_insert = true })
	end,

	dependencies = {
		{ "mason-org/mason.nvim", opts = {} },
		{ "neovim/nvim-lspconfig", lazy = false },
	},
	opts = {
		ensure_installed = lsps,
	},
}
