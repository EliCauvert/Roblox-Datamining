local _ = script:FindFirstAncestor("SduiBuilder").Parent

local function _(p1, p2)
	return (next(p1, p2))
end

return function(p1): boolean
	local CountP2 = #p1
	
	return CountP2 > 0 and next(p1, CountP2) == nil
end