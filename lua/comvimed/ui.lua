local M = {}

function M.open_terminal_with(cmd)
  -- Open a terminal below and run the command
  -- Uses a single command string (shell will parse it)
  if not cmd or cmd == '' then return end
  -- Use belowright split with terminal for Neovim
  vim.cmd('belowright split')
  -- make a small height terminal
  vim.cmd('resize 12')
  vim.cmd('terminal ' .. cmd)
  -- enter terminal mode automatically
  -- (leave the user in terminal; user can <C-\><C-n> to get back)
  -- (or go to insert mode with 'i' and then <C-d> or <C-c>)
end

return M
