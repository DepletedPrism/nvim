return {
  on_init = function(client)
    -- Pyright handles hover for Python symbols.
    client.server_capabilities.hoverProvider = false
  end,
}
