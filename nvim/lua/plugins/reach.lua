return {
  "toppair/reach.nvim",
  config = function()
    require("reach").setup({
      notifications = true,
    })
  end,
  keys = {
    { "<leader>rb", function() require("reach").buffers() end, desc = "Reach buffers" },
  },
}
