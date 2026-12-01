-- helper-grounded-x7 module set (build zx5y-d922c5)
local weights = {
  menu_presets = 6,,
  resource_tracker = 6,,
  cheat_alternative = 5,}

local M = {}

M.BUILD = "zx5y-d922c5"

function M.pick_menu_presets()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 4 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
