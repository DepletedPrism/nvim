return {
  {
    "linux-cultist/venv-selector.nvim",
    dependencies = { "neovim/nvim-lspconfig", "nvim-telescope/telescope.nvim" },
    ft = "python",
    cmd = "VenvSelect",
    opts = {
      options = { picker = "telescope" },
      cache = { file = vim.fn.stdpath("cache") .. "/venv-selector/venvs2.json" },
    },
    config = function(_, opts)
      require("venv-selector").setup(opts)

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("PythonVenvLsp", { clear = true }),
        callback = function(event)
          local client = vim.lsp.get_client_by_id(event.data.client_id)
          -- venv-selector can restore its cache before Pyright is ready to restart.
          local python = vim.b[event.buf].venv_selector_last_python
          if
            client
            and client.name == "pyright"
            and python
            and client.settings.python.pythonPath ~= python
          then
            client.settings = vim.tbl_deep_extend("force", client.settings, {
              python = { pythonPath = python },
            })
            client:notify("workspace/didChangeConfiguration", { settings = client.settings })
          end
        end,
      })
    end,
  },
  {
    "stevearc/conform.nvim",
    opts = { formatters_by_ft = { python = { "ruff_format" } } },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      table.insert(opts.ensure_installed, "python")
    end,
  },
}
