return {
  {
    "neovim/nvim-lspconfig",
    config = function()
      require("config.lsp")
    end,
  },
  {
    "nvim-tree/nvim-tree.lua",
    opts = function(_, opts)
      local api = require("nvim-tree.api")
      local GitBadge = api.Decorator:extend()

      function GitBadge:new()
        self.enabled = true
        self.highlight_range = "none"
        self.icon_placement = "right_align"
      end

      local function badge(letter, status)
        return { { str = letter, hl = { "NvimTreeGit" .. status .. "Icon" } } }
      end

      local special = {
        ["??"] = badge("U", "New"),
        ["!!"] = badge("I", "Ignored"),
        dirty = badge("M", "Dirty"), -- A dirty submodule.
      }
      local conflict = badge("!", "Merge")
      local folder = badge("•", "Dirty")
      local highlights = { D = "Deleted", R = "Renamed" }

      function GitBadge:icons(node)
        local status = node.git_status
        if not status then
          return
        end

        local xy = status.file
        if not xy then
          local children = status.dir
          if children and (children.direct or children.indirect) then
            return folder
          end
          return
        end

        if special[xy] then
          return special[xy]
        end
        if xy:find("U", 1, true) or xy == "AA" or xy == "DD" then
          return conflict
        end

        -- Git reports the index first and the worktree second.
        local worktree = xy:sub(2, 2)
        if worktree ~= " " then
          return badge(worktree, highlights[worktree] or "Dirty")
        end
        local index = xy:sub(1, 1)
        return badge(index, highlights[index] or "Staged")
      end

      opts.renderer.icons.show = opts.renderer.icons.show or {}
      opts.renderer.icons.show.git = false
      opts.renderer.decorators = opts.renderer.decorators
        or api.config.default().renderer.decorators
      table.insert(opts.renderer.decorators, GitBadge)
    end,
    init = function()
      -- Register before netrw's startup handler.
      vim.api.nvim_create_autocmd("VimEnter", {
        once = true,
        nested = true, -- Let the tabline receive BufDelete for the directory buffer.
        desc = "Open a workspace for a directory argument",
        callback = function(event)
          local directory = vim.api.nvim_buf_get_name(event.buf)
          if
            vim.fn.argc() ~= 1
            or vim.fn.isdirectory(directory) ~= 1
            or vim.bo[event.buf].modified
          then
            return
          end

          vim.cmd.enew()
          if vim.api.nvim_buf_is_valid(event.buf) then
            vim.api.nvim_buf_delete(event.buf, {})
          end

          vim.api.nvim_set_current_dir(directory)
          require("nvim-tree.api").tree.open({ path = vim.fn.getcwd() })
        end,
      })
    end,
  },
}
