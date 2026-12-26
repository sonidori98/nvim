-- プロジェクトの整形ツールに合わせる．oxfmtの設定かnode_modulesのoxfmtがあればoxfmt，無ければprettier
local oxfmt_configs = { ".oxfmtrc.json", ".oxfmtrc.jsonc", "oxfmt.config.ts", "oxfmt.config.mts" }

local function project_uses_oxfmt(filename)
	if vim.fs.root(filename, oxfmt_configs) then
		return true
	end
	for dir in vim.fs.parents(filename) do
		if vim.uv.fs_stat(vim.fs.joinpath(dir, "node_modules", ".bin", "oxfmt")) then
			return true
		end
	end
	return false
end

local web = { "oxfmt", "prettier", stop_after_first = true }

return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	opts = {
		format_on_save = {
			timeout_ms = 500,
			lsp_format = "fallback",
		},
		formatters_by_ft = {
			lua = { "stylua" },
			sh = { "shfmt" },
			c = { "clang-format" },
			cpp = { "clang-format" },
			rust = { "rustfmt" },
			python = { "ruff_fix", "ruff_format", "ruff_organize_imports" },
			javascript = web,
			typescript = web,
			vue = web,
			html = web,
			css = web,
			nix = { "nixfmt" },
			fsharp = { "fantomas" },
		},
		formatters = {
			oxfmt = {
				condition = function(_, ctx)
					return project_uses_oxfmt(ctx.filename)
				end,
			},
		},
	},
}
