local lib = {}

---@param mode string|table
---@param lhs string
---@param rhs string|function
---@param opts? vim.keymap.set.Opts
function lib.map(mode, lhs, rhs, opts)
  local common_opts = { silent = true }
  if opts == nil then
    opts = common_opts
  else
    opts = vim.tbl_deep_extend("keep", opts, common_opts)
  end
  vim.keymap.set(mode, lhs, rhs, opts)
end

return lib
