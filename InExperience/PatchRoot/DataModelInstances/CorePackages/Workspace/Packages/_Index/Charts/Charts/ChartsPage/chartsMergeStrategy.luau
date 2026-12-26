-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("Charts").Parent
local FFlagSduiChartsRequestPlaceholders = require(Parent.SharedFlags).FFlagSduiChartsRequestPlaceholders
local _ = require(Parent.SduiSharedUtilities)

local function hasAnyOverlap(List, List1): boolean
	if List == nil or #List == 0 then
		return false
	end
	local T = {}
	
	for _, Value in List do
		T[Value] = true
	end
	for _, Value1 in List1 do
		if T[Value1] then
			return true
		end
	end
	return false
end

return function(Entry, p1, p2)
	-- upvalues: FFlagSduiChartsRequestPlaceholders (copy), hasAnyOverlap (copy)
	return if FFlagSduiChartsRequestPlaceholders and #Entry == 1 and Entry[1] == "entry_order" then if hasAnyOverlap(p2, p1) then "replace" else "append" else nil
end