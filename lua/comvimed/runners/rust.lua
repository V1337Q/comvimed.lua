local ui = require('comvimed.ui')
local signs = require('comvimed.signs')
local M = {}


local function find_main()
  -- search for "fn main()" in current buffer, return line or nil
  local bufnr = vim.api.nvim_get_current_buf()
  local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
  for i, line in ipairs(lines) do
    if line:match('%f[%w]fn%s+main%s*%(') then
      return i
    end
  end
  return nil
end


function M.render_play_button()
  local lnum = find_main()
  if lnum then
    signs.place_play(nil, lnum)
  else
    signs.unplace()
  end
end

function M.run()
  if vim.fn.filereadable('Cargo.toml') == 1 then
    ui.open_terminal_with('cargo run')
  else
    vim.notify('Cargo.toml not found in the current directory.', vim.log.levels.WARN)
  end
end

function M.run_test_at_cursor()
  local bufnr = vim.api.nvim_get_current_buf()
  local cursor = vim.api.nvim_win_get_cursor(0)
  local lnum = cursor[1]
  local lines = vim.api.nvim_buf_get_lines(bufnr, math.max(0, lnum - 2), lnum + 1, false)


  -- naive detection: check current or previous line for #[test] and fn name
  local cur = lines[#lines]
  local prev = lines[#lines - 1]
  local fn_line
  if prev and prev:match('^%s*#%[test%]') then
    fn_line = cur
  elseif cur and cur:match('^%s*#%[test%]') then
    -- test attribute above next line; grab next line
    fn_line = lines[#lines + 1]
  else
    fn_line = vim.api.nvim_buf_get_lines(bufnr, lnum - 1, lnum, false)[1]
  end


  -- fallback: search forward/backward for the nearest fn after attribute
  local test_name
  if fn_line then
    test_name = fn_line:match('^%s*fn%s+(%w+)%s*%(')
  end


  if not test_name then
    -- fallback: try to search near cursor for fn <name>(
    for i = lnum - 5, lnum + 5 do
      local l = vim.api.nvim_buf_get_lines(bufnr, i - 1, i, false)[1]
      if l and l:match('^%s*fn%s+[%w_]+%s*%(') then
        test_name = l:match('^%s*fn%s+(%w+)%s*%(')
        break
      end
    end
  end


  if test_name then
    ui.open_terminal_with('cargo test ' .. test_name .. ' -- --exact --show-output')
  else
    vim.notify('No unit test found at the cursor position.', vim.log.levels.INFO)
  end
end

return M
