-- Core
require("core.options")
require("core.keymaps")
require("core.autocmd")
require("core.lsp")
require("core.notes")
-- Plugins
require("core.lazy")

local ok, matugen = pcall(require, "matugen")
if ok then
	matugen.setup()
end
