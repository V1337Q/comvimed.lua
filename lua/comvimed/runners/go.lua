local ui = require('comvimed.ui')
local M = {}


function M.run()
  local fname = vim.fn.expand('%:t')
  local base = vim.fn.expand('%:t:r')
  ui.open_terminal_with('go build ' .. fname .. ' && ./' .. base)
end

function M.run_tests()
  local base = vim.fn.expand('%:t:r')
  if base:match('_test$') then
    ui.open_terminal_with('go test')
  else
    vim.notify('Naming convention is wrong (expected *_test.go)', vim.log.levels.WARN)
  end
end

return M
