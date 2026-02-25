return {
  "akinsho/bufferline.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("bufferline").setup({
      options = {
        numbers = function(opts)
          return string.format('%s|%s', opts.id, opts.raise(opts.ordinal))
        end,
        separator_style = "thin",
        diagnostics = "nvim_lsp",
        diagnostics_indicator = function(count, level, diagnostics_dict, context)
          return "(" .. count .. ")"
        end,
        always_show_bufferline = true,
        offsets = {
          {
            filetype = "NvimTree",
            text = "File Explorer",
            highlight = "Directory",
            text_align = "center",
          },
        },
        show_buffer_icons = true,
        show_buffer_close_icons = true,
        show_close_icon = true,
        indicator_icon = '▎',
        modified_icon = '●',
        close_icon = '',
        max_name_length = 18,
        max_prefix_length = 15,
        tab_size = 18,
        diagnostics_update_in_insert = false,
      },
    })
  end,
}
