local _ = script:FindFirstAncestor("GameTile").Parent
local ToGameImpressionItemModule = require(script.Parent.toGameImpressionItem)

return function(List, p1)
	-- upvalues: ToGameImpressionItemModule (copy)
	local t = {}
	
	for _, value in List do
		local v1 = p1[value]
		
		if v1 ~= nil then
			t[value] = ToGameImpressionItemModule(v1)
		end
	end
	return t
end