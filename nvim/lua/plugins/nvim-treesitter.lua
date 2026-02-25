return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("nvim-treesitter").setup()

      -- Install any missing parsers
      local wanted = {
        "c", "lua", "rust", "python", "html",
        "javascript", "regex", "bash", "todotxt", "vim", "dockerfile",
      }
      local installed = require("nvim-treesitter.config").get_installed("parsers")
      local missing = vim.tbl_filter(function(p)
        return not vim.list_contains(installed, p)
      end, wanted)
      if #missing > 0 then
        require("nvim-treesitter.install").install(missing)
      end

      -- Enable treesitter highlighting for every filetype
      vim.api.nvim_create_autocmd("FileType", {
        callback = function()
          pcall(vim.treesitter.start)
        end,
      })

      -- Also start treesitter for the buffer that triggered this plugin to load
      pcall(vim.treesitter.start)
    end,
  },
}
