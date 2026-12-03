return {
  {
    "iamcco/markdown-preview.nvim",
    ft = "markdown",
    build = "npx --yes yarn@1.22.22 --cwd app install --frozen-lockfile --production --non-interactive",
    init = function()
      vim.g.mkdp_open_ip = "127.0.0.1"
      vim.g.mkdp_echo_preview_url = 1
    end,
  },
}
