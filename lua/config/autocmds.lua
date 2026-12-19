-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- LazyVim wraps markdown on FileType, which doesn't fire for buffers CodeDiff already loaded.
vim.api.nvim_create_autocmd("BufWinEnter", {
  group = vim.api.nvim_create_augroup("markdown_wrap", { clear = true }),
  callback = function(event)
    local lifecycle = package.loaded["codediff.ui.lifecycle"]
    local in_review = lifecycle and lifecycle.get_session(vim.api.nvim_get_current_tabpage())
    if vim.bo[event.buf].filetype == "markdown" and not in_review then
      vim.wo.wrap = true
    end
  end,
})
