local config_mod = require('comvimed.config')
local signs = require('comvimed.signs')
local rust = require('comvimed.runners.rust')
local cpp = require('comvimed.runners.cpp')
local python = require('comvimed.runners.python')
local go = require('comvimed.runners.go')

local M = {}

M.opts = {}

function M.setup(opts)
  M.opts = vim.tbl_deep_extend('force', config_mod.defaults, opts or {})

  signs.define_signs()

  if M.opts.play_button then
    vim.api.nvim_create_autocmd('FileType', {
      pattern = 'rust',
      callback = function()
        rust.render_play_button()
      end,
    })
  end

  if M.opts.keymaps then
    M.set_keymaps()
  end
end

function M.set_keymaps()
  local km = M.opts.mappings
  local opts = { noremap = true, silent = true }

  vim.keymap.set('n', km.run_main, function()
    local ft = vim.bo.filetype
    if ft == 'rust' then
      rust.run()
    elseif ft == 'cpp' or ft == 'c++' then
      cpp.run()
    elseif ft == 'python' then
      python.run()
    elseif ft == 'go' then
      go.run()
    else
      vim.notify('Action not available yet for filetype: ' .. ft, vim.log.levels.INFO)
    end
  end, opts)

  vim.keymap.set('n', km.find_fn, function() rust.render_play_button() end, opts)
  vim.keymap.set('n', km.run_test, function() rust.run_test_at_cursor() end, opts)
  vim.keymap.set('n', km.open_term, function() vim.cmd('belowright terminal') end, opts)

  vim.keymap.set('n', km.run_any, function()
    local ft = vim.bo.filetype
    if ft == 'rust' then
      rust.run()
    elseif ft == 'cpp' or ft == 'c++' then
      cpp.run()
    elseif ft == 'python' then
      python.run()
    elseif ft == 'go' then
      go.run()
    else
      vim.notify('Action not available yet for filetype: ' .. ft, vim.log.levels.INFO)
    end
  end, opts)

  vim.keymap.set('n', km.unit_tests, function()
    local ft = vim.bo.filetype
    if ft == 'rust' then
      rust.run_test_at_cursor()
    elseif ft == 'python' then
      python.unit_tests()
    elseif ft == 'go' then
      go.run_tests()
    elseif ft == 'cpp' then
      cpp.unit_tests()
    else
      vim.notify('Unit tests not available yet for filetype: ' .. ft, vim.log.levels.INFO)
    end
  end, opts)
end

-- expose some runner functions
M.run_rust = rust.run
M.run_rust_test = rust.run_test_at_cursor
M.run_cpp = cpp.run
M.run_python = python.run
M.run_go = go.run

return M
