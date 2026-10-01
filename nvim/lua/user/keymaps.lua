-- Space is my leader.
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- When text is wrapped, move by terminal rows, not lines, unless a count is provided.
vim.keymap.set('n', 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true })
vim.keymap.set('n', 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true })

-- Reselect visual selection after indenting.
vim.keymap.set('v', '<', '<gv')
vim.keymap.set('v', '>', '>gv')

-- Maintain the cursor position when yanking a visual selection.
-- http://ddrscott.github.io/blog/2016/yank-without-jank/
vim.keymap.set('v', 'y', 'myy`y')

-- Paste replace visual selection without copying it
vim.keymap.set('v', 'p', '"_dP')

-- Easy insertion of a trailing ; or , from insert mode.
vim.keymap.set('i', ';;', '<Esc>A;')
vim.keymap.set('i', ',,', '<Esc>A,')

-- Clear search highlighting
vim.keymap.set('n', '<Leader>k', ':nohlsearch<CR>')

-- Open the current file in the default program for macOS
vim.keymap.set('n', '<Leader>x', ':!open %<CR><CR>')

-- Move text up and down
-- Use British keyboard on macOS
vim.keymap.set('i', '<A-j>', '<Esc>:move .+1<CR>==gi')
vim.keymap.set('i', '<A-k>', '<Esc>:move .-2<CR>==gi')
vim.keymap.set('n', '<A-j>', ':move .+1<CR>==')
vim.keymap.set('n', '<A-k>', ':move .-2<CR>==')
vim.keymap.set('v', '<A-j>', ":move '>+1<CR>gv=gv")
vim.keymap.set('v', '<A-k>', ":move '<-2<CR>gv=gv")

vim.keymap.set("n", "<leader>ac", function()
  local node = vim.treesitter.get_node()

  if not node then
    vim.notify("Treesitter node not found", vim.log.levels.WARN)
    return
  end

  -- Поднимаемся вверх до HTML element
  while node and node:type() ~= "element" do
    node = node:parent()
  end

  if not node then
    vim.notify("HTML element not found", vim.log.levels.WARN)
    return
  end

  -- Ищем start_tag внутри element
  local start_tag

  for child in node:iter_children() do
    if child:type() == "start_tag" or child:type() == "self_closing_tag" then
      start_tag = child
      break
    end
  end

  if not start_tag then
    vim.notify("Opening tag not found", vim.log.levels.WARN)
    return
  end

  local start_row, _, end_row, end_col = start_tag:range()

  -- Для обычного HTML-тега конец start_tag — после `>`,
  -- поэтому вставляем перед `>`.
  local insert_row = end_row
  local insert_col = end_col - 1

  vim.api.nvim_buf_set_text(
    0,
    insert_row,
    insert_col,
    insert_row,
    insert_col,
    { ' class=""' }
  )

  -- Курсор внутрь ""
  vim.api.nvim_win_set_cursor(0, {
    insert_row + 1,
    insert_col + 8,
  })

  vim.cmd("startinsert")
end, {
  desc = "Add class to current HTML element",
})
