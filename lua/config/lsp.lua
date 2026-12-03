require("nvchad.configs.lspconfig").defaults()

vim.filetype.add({
  extension = { hip = "hip" },
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("CliceCompletion", { clear = true }),
  callback = function(event)
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if
      client
      and client.name == "clice"
      and client:supports_method("textDocument/completion", event.buf)
    then
      vim.lsp.completion.enable(true, client.id, event.buf, { autotrigger = true })
    end
  end,
})

vim.lsp.enable({ "clice", "html", "cssls", "ruff", "pyright" })
