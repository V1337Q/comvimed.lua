-- Minimal loader that calls setup on require('comvimed')
local ok, comvimed = pcall(require, 'comvimed')
if ok and comvimed and comvimed.setup then
  comvimed.setup()
end
