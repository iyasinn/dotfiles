local notes = vim.fn.expand("~/Documents/obsidian/brain")

return {
  "obsidian-nvim/obsidian.nvim",
  name = "obsidian-community", -- Keep the old epwalsh checkout separate.
  main = "obsidian",
  version = "*",
  event = { "BufReadPre " .. notes .. "/**.md", "BufNewFile " .. notes .. "/**.md" },
  keys = {
    {
      "<leader>mi",
      function()
        vim.cmd.edit(vim.fn.fnameescape(notes .. "/index.md"))
      end,
      desc = "Notes index",
    },
    { "<leader>mn", "<cmd>Obsidian new<cr>", desc = "New note" },
    { "<leader>mf", "<cmd>Obsidian quick_switch<cr>", desc = "Find note" },
    { "<leader>ms", "<cmd>Obsidian search<cr>", desc = "Search notes" },
    { "<leader>md", "<cmd>Obsidian today<cr>", desc = "Daily note" },
    { "<leader>mj", "<cmd>Obsidian dailies<cr>", desc = "Browse journal" },
    { "<leader>mt", "<cmd>Obsidian tags<cr>", desc = "Browse note tags" },
    { "<leader>mo", "<cmd>Obsidian open<cr>", ft = "markdown", desc = "Open in Obsidian" },
    { "<leader>mc", "<cmd>Obsidian toggle_checkbox<cr>", ft = "markdown", desc = "Toggle checkbox" },
    { "<leader>me", ":Obsidian extract_note<cr>", mode = "x", ft = "markdown", desc = "Extract selection to note" },
    { "<leader>mb", "<cmd>Obsidian backlinks<cr>", ft = "markdown", desc = "Note backlinks" },
    { "<leader>ml", "<cmd>Obsidian follow_link<cr>", ft = "markdown", desc = "Follow note link" },
  },
  opts = function()
    vim.fn.mkdir(notes, "p")
    return {
      legacy_commands = false,
      workspaces = { { name = "notes", path = notes } },
      notes_subdir = "atomic/notes",
      new_notes_location = "notes_subdir",
      daily_notes = { folder = "atomic/journal" },
      picker = { name = "snacks.picker" },
      frontmatter = { enabled = false },
      ui = { enabled = false }, -- render-markdown handles display.
      note_id_func = require("obsidian.builtin").title_id,
    }
  end,
}
