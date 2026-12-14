-- Recognize Caddyfile as its own filetype
vim.filetype.add({
  filename = {
    ["Caddyfile"] = "caddyfile",
  },
  pattern = {
    [".*Caddyfile.*"] = "caddyfile",
  },
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "caddyfile",
  callback = function()
    vim.bo.commentstring = "# %s"
  end,
})
