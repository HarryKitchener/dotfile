return {
  "github/copilot.vim",
  event = "InsertEnter",
  init = function()
    vim.g.copilot_no_tab_map = true
  end,
  keys = {
    { "<C-A>", 'copilot#Accept("<CR>")', mode = "i", expr = true, replace_keycodes = false, noremap = true, silent = true, desc = "Copilot accept" },
  },
}
