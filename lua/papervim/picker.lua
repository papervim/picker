---@class papervim.picker.opts
---@field icon papervim.picker.icon

---@alias papervim.picker.get_icon fun(string): glyph: string, hl: string|integer, is_default: boolean

---@class papervim.picker.icon
---@field file papervim.picker.get_icon
---@field filetype papervim.picker.get_icon
---@field directory papervim.picker.get_icon
---@field unix papervim.picker.get_icon

---@type papervim.picker.opts
local config = {
  icon = {
    file = function() return "", 0, true end,
    filetype = function() return "", 0, true end,
    directory = function() return "", 0, true end,
    unix = function() return "", 0, true end,
  },
}

return {
  ---@param opts? papervim.picker.opts
  setup = function(opts)
    if opts then
      config = vim.tbl_deep_extend("force", config, opts)
    end
  end,
  get_opts = function() return config end,
}
