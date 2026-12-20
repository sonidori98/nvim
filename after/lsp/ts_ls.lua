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

-- 型が長いとコードが読めなくなるので，ヒントの表示を切り詰める
local max_hint_length = 30

local function truncate(text)
	if vim.fn.strchars(text) <= max_hint_length then
		return text
	end
	return vim.fn.strcharpart(text, 0, max_hint_length) .. "…"
end

local function inlay_hint_handler(err, result, ctx)
	for _, hint in ipairs(result or {}) do
		if type(hint.label) == "string" then
			hint.label = truncate(hint.label)
		else
			local used, cut = 0, false
			for _, part in ipairs(hint.label) do
				local len = vim.fn.strchars(part.value)
				if cut then
					part.value = ""
				elseif used + len > max_hint_length then
					part.value = vim.fn.strcharpart(part.value, 0, max_hint_length - used) .. "…"
					cut = true
				else
					used = used + len
				end
			end
		end
	end
	return vim.lsp.handlers["textDocument/inlayHint"](err, result, ctx)
end

return {
	handlers = {
		["textDocument/inlayHint"] = inlay_hint_handler,
	},
	init_options = {
		plugins = { vue_plugin },
	},
	filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
	settings = {
		typescript = { inlayHints = inlay_hints },
		javascript = { inlayHints = inlay_hints },
	},
}
