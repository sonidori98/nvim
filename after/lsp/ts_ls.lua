-- ts_lsは頼まないとインレイヒントを返さないので，VSCodeと同じ程度に出させる
local inlay_hints = {
	includeInlayParameterNameHints = "literals",
	includeInlayFunctionParameterTypeHints = true,
	includeInlayVariableTypeHints = false,
	includeInlayPropertyDeclarationTypeHints = true,
	includeInlayFunctionLikeReturnTypeHints = true,
	includeInlayEnumMemberValueHints = true,
}

-- .vueのscriptの型情報はts_lsが出すので，vue_lsのプラグインを読ませて，vueのファイルにも付ける
local vue_plugin = {
	name = "@vue/typescript-plugin",
	location = vim.fs.joinpath(
		vim.fn.stdpath("data"),
		"mason",
		"packages",
		"vue-language-server",
		"node_modules",
		"@vue",
		"language-server"
	),
	languages = { "vue" },
	configNamespace = "typescript",
}

return {
	init_options = {
		plugins = { vue_plugin },
	},
	filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
	settings = {
		typescript = { inlayHints = inlay_hints },
		javascript = { inlayHints = inlay_hints },
	},
}
