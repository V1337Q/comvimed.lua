local ui = require('comvimed.ui')
local M = {}


function M.run()
  local fname = vim.fn.expand('%:t')
  ui.open_terminal_with('python ' .. fname)
end

function M.unit_tests()
  -- tries pytest, otherwise suggests installing
  if vim.fn.executable('pytest') == 1 then
    ui.open_terminal_with('pytest')
  elseif vim.fn.executable('pacman') == 1 then
    ui.open_terminal_with('sudo pacman -S pytest')
  elseif vim.fn.executable('apt') == 1 then
    ui.open_terminal_with('sudo apt install python3-pytest')
  elseif vim.fn.executable('dnf') == 1 then
    ui.open_terminal_with('dnf install pytest')
  else
    vim.notify('Package manager not supported yet :(', vim.log.levels.WARN)
  end
end

return M
