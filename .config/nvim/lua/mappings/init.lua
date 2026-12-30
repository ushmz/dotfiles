---Set keymap
---@param mode string | table Mode short name or list of modes
---@param keys string Left-hand side {lhs} of the mapping.
---@param cmd string | function Right-hand side {rhs} of the mapping.
local function keymap(mode, keys, cmd, opts)
  vim.keymap.set(mode, keys, cmd, { noremap = true, silent = true, unpack(opts or {}) })
end

keymap("", "<Space>", "<Nop>")
vim.g.mapleader = " "
vim.g.maplocalleader = " "

keymap("i", "jj", "<ESC>")
keymap("n", "<leader>w", ":<C-u>w<CR>")
keymap("n", "<leader>q", ":<C-u>q<CR>")
keymap("n", "mm", "ddp")
keymap("n", "<ESC><ESC>", ":<C-u>nohlsearch<CR>")
keymap("n", "<leader>l", ":cclose|lclose<CR>")
keymap("n", "<C-w>n", ":<C-u>tabnew<CR>")
keymap("n", "<C-w>,", ":<C-u>tabprev<CR>")
keymap("n", "<C-w>.", ":<C-u>tabnext<CR>")
keymap("n", "<C-w>t", ":<C-u>tab split<CR>")
-- TODO: visual mode
keymap("n", "g/", ":<C-u>norm gcc<CR>")
keymap("v", "p", '"_xP')
keymap({ "n", "v" }, "gy", '"+y')
keymap({ "c", "i" }, "<C-p>", "<Up>")
keymap({ "c", "i" }, "<C-n>", "<Down>")
keymap({ "c", "i" }, "<C-b>", "<Left>")
keymap({ "c", "i" }, "<C-f>", "<Right>")
keymap({ "c", "i" }, "<C-a>", "<Home>")
keymap({ "c", "i" }, "<C-e>", "<End>")
keymap({ "c", "i" }, "<C-d>", "<Del>")
keymap({ "c", "i" }, "<C-h>", "<BS>")
keymap({ "n", "x" }, "G", "Gzz")
keymap({ "n", "x" }, "n", "nzz")
keymap({ "n", "x" }, "N", "Nzz")
keymap({ "n", "x" }, "*", "*zz")
keymap({ "n", "x" }, ")", ")zz")
keymap({ "n", "x" }, "(", "(zz")
keymap({ "n", "x" }, "}", "}zz")
keymap({ "n", "x" }, "{", "{zz")
keymap({ "n", "x" }, "<C-f>", "<C-f>zz")
keymap({ "n", "x" }, "<C-b>", "<C-b>zz")
keymap({ "n", "x" }, "<C-d>", "<C-d>zz")
keymap({ "n", "x" }, "<C-u>", "<C-u>zz")
keymap({ "n", "x" }, "x", '"_x')
keymap({ "n", "x" }, "s", '"_s')
keymap({ "n", "x" }, "gh", "g^")
keymap({ "n", "x" }, "gl", "g$")
keymap({ "t" }, "<Esc><Esc>", [[<C-\><C-n>]])

keymap("x", "<leader>q", function()
  local region = vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), { type = vim.fn.mode() })

  local result = {}
  for _, line in ipairs(region) do
    table.insert(result, '"' .. line .. '",')
  end

  vim.fn.setreg("+", table.concat(result, "\n") .. "\n")
  vim.api.nvim_input("<Esc>")
end, { desc = "Wrap selected lines with quotes, append comma, copy to clipboard" })

keymap({ "n" }, "gf", function()
  local cfile = vim.fn.expand("<cfile>")
  if string.match(cfile, "^https?://") then
    vim.fn.system({ "open", cfile })
  else
    vim.cmd("normal! gF")
  end
end)

keymap({ "n" }, "ygF", function()
  vim.fn.setreg("+", vim.fn.expand("%:t"))
end, { desc = "Copy file name to clipboard" })

keymap({ "n" }, "ygf", function()
  vim.fn.setreg("+", vim.fn.expand("%:."))
end, { desc = "Copy relative path to clipboard" })
