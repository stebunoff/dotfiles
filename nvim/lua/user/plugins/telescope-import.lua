require("telescope").load_extension("import")

require("import").setup({
  picker = "telescope",
  highlight_imported = true,
  insert_at_top = true,
  use_relative_imports = true,

})

vim.keymap.set("n", "<leader>i", function()
  require("import").pick()
end, { desc = "Import symbol" })
