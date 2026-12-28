return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = "markdown",
  dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.icons" },
  keys = {
    { "<leader>mr", "<cmd>RenderMarkdown toggle<cr>", ft = "markdown", desc = "Toggle Markdown rendering" },
  },
  opts = {
    anti_conceal = { enabled = true },
    heading = { sign = false },
    code = { sign = false, width = "block", right_pad = 1 },
  },
}
