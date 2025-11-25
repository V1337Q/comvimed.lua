local M = {}


function M.define_signs()
  -- nice play icon, uses a patched font to show correctly
  pcall(vim.fn.sign_define, 'ComvimedPlay', { text = '', texthl = 'Comment' })
end

function M.place_play(bufnr, lnum)
  if not bufnr then bufnr = vim.api.nvim_get_current_buf() end
  if not lnum or lnum <= 0 then return end
  pcall(vim.fn.sign_place, 1, 'comvimed', 'ComvimedPlay', bufnr, { lnum = lnum })
end

function M.unplace(bufnr)
  if not bufnr then bufnr = vim.api.nvim_get_current_buf() end
  pcall(vim.fn.sign_unplace, 'comvimed', { buffer = bufnr })
end

return M
