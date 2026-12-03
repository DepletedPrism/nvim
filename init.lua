vim.g.base46_cache = vim.fn.stdpath("data") .. "/base46/"
require("config.lazy")

local cache = vim.g.base46_cache
if not vim.uv.fs_stat(cache .. "defaults") or not vim.uv.fs_stat(cache .. "statusline") then
  require("base46").load_all_highlights()
end

dofile(cache .. "defaults")
dofile(cache .. "statusline")

require("config.options")
require("config.autocmds")

vim.schedule(function()
  require("config.mappings")
end)
