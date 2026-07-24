-- Rename this file to .nvim.lua
--
-- Be sure to have the following lines in your init.lua:
--     vim.exrc = true
--     vim.secure = true
--
-- Come back to this file and run the command `:trust`
-- Then restart neovim

local filetypes = {
	"javascript",
	"typescript",
	"javascriptreact",
	"typescriptreact",
	"json",
}

-- Override the configs for the nvim-lint plugin
local lint = require("lint")
for _, ft in ipairs(filetypes) do
	lint.linters_by_ft[ft] = { "biomejs" }
end
