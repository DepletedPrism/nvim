require("nvchad.autocmds")

-- NvChad provides the Tree-sitter opts through a function.
vim.api.nvim_create_user_command("TSInstallAll", function()
  local spec = require("lazy.core.config").plugins["nvim-treesitter"]
  local opts = require("lazy.core.plugin").values(spec, "opts", false)
  require("nvim-treesitter").install(opts.ensure_installed)
end, { desc = "Install configured Tree-sitter parsers" })
