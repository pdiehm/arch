require("user.plugins.cmp")
require("user.plugins.conform")
require("user.plugins.csvview")
require("user.plugins.oil")
require("user.plugins.telescope")
require("user.plugins.todo-comments")

require("gitsigns").setup()
require("nvim-ts-autotag").setup()

require("lualine").setup({
  sections = { lualine_x = { "lsp_status", "filetype" } },
})

require("bufferline").setup({
  options = {
    always_show_bufferline = false,
    indicator = { style = "none" },
    max_name_length = 16,
    mode = "tabs",
    separator_style = { "|", "|" },
    show_buffer_close_icons = false,
    show_close_icon = false,
    show_duplicate_prefix = false,
    tab_size = 0,
  },
})

require("toggleterm").setup({
  open_mapping = "<A-Return>",
  size = 8,
})
