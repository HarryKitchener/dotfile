return {
  "kkoomen/vim-doge",
  build = ":call doge#install()",
  init = function()
    vim.g.doge_mapping_comment_jump_forward = "<leader>dn"
    vim.g.doge_mapping_comment_jump_backward = "<leader>dp"
  end,
  keys = {
    { "<leader>ds", ":DogeGenerate google<CR>", desc = "Generate docs (google style)" },
  },
}
