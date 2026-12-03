---@type ChadrcConfig
return {
  base46 = {
    theme = "catppuccin",
    hl_override = {
      -- Standard syntax groups shared by multiple languages.
      Conditional = { bold = true },
      Exception = { bold = true },
      Include = { bold = true },
      Keyword = { bold = true },
      Label = { bold = true },
      Operator = { bold = true },
      Repeat = { bold = true },
      Statement = { bold = true },
      StorageClass = { bold = true },
      Structure = { bold = true },
      Type = { bold = true },
      Typedef = { bold = true },

      -- Apply the same style in buffers already using Tree-sitter.
      ["@keyword"] = { bold = true },
      ["@keyword.conditional"] = { bold = true },
      ["@keyword.conditional.ternary"] = { bold = true },
      ["@keyword.exception"] = { bold = true },
      ["@keyword.function"] = { bold = true },
      ["@keyword.operator"] = { bold = true },
      ["@keyword.repeat"] = { bold = true },
      ["@keyword.return"] = { bold = true },
      ["@keyword.storage"] = { bold = true },
      ["@type.builtin"] = { bold = true },
      ["@variable.builtin"] = { bold = true },
    },
  },
}
