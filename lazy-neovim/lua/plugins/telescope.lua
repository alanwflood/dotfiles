return {
  {
    "nvim-telescope/telescope.nvim",
    -- A function so telescope is only required once it's installed and loading.
    opts = function(_, opts)
      local action = require("telescope.actions")
      local action_layout = require("telescope.actions.layout")
      opts.defaults = vim.tbl_deep_extend("force", opts.defaults or {}, {
        sorting_strategy = "ascending",
        layout_strategy = "flex",
        layout_config = {
          prompt_position = "top",
        },
        mappings = {
          n = {
            ["p"] = action_layout.toggle_preview,
            ["-"] = action.delete_buffer,
          },
        },
      })
    end,
  },
}
