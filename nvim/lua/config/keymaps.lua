-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Open current file (PDF, etc.) in external viewer (Evince via xdg-open)
vim.keymap.set("n", "<leader>cP", function()
  vim.fn.jobstart({ "xdg-open", vim.fn.expand("%:p") }, { detach = true })
end, { desc = "Preview PDF externally" })

-- Run current file in a bottom split terminal (code-runner replacement)
vim.keymap.set("n", "<leader>rr", function()
  local runners = {
    python = "python3",
    javascript = "node",
    go = "go run",
    java = "java",
    sh = "bash",
    lua = "lua",
  }
  local cmd = runners[vim.bo.filetype]
  if not cmd then
    vim.notify("No runner for filetype: " .. vim.bo.filetype, vim.log.levels.WARN)
    return
  end
  vim.cmd("split | terminal " .. cmd .. " " .. vim.fn.shellescape(vim.fn.expand("%:p")))
end, { desc = "Run current file" })

-- VSCode-style format-on-paste: paste then reindent (prettier pass follows via autosave)
vim.keymap.set("n", "p", function()
  vim.cmd(("normal! \"%s%dp"):format(vim.v.register, vim.v.count1))
  pcall(vim.cmd, "silent! normal! `[v`]=")
end, { desc = "Paste + reindent" })
