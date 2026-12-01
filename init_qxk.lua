-- helper-grounded-x7 module set (build zx5y-d922c5)
local weights = {
  menu_presets = 7,,
  resource_tracker = 8,,
  cheat_alternative = 2,}

local M = {}

M.BUILD = "zx5y-d922c5"

function M.pick_menu_presets()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 6 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
