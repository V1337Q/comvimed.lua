local ui = require('comvimed.ui')
local M = {}


function M.run()
  local fname = vim.fn.expand('%:t')
  local base = vim.fn.expand('%:t:r')
  ui.open_terminal_with('g++ ' .. fname .. ' -o ' .. base .. ' && ./' .. base)
end

function M.unit_tests()
  -- placeholder: user can adapt
  vim.notify('C unit test runner invoked (adapt as needed)', vim.log.levels.INFO)
end

return M
