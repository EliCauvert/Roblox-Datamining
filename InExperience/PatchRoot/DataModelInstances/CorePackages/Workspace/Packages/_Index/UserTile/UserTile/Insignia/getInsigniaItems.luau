local InsigniaTypeModule = require(script:FindFirstAncestor("UserTile").Enums.InsigniaType)

return function(p1)
	-- upvalues: InsigniaTypeModule (copy)
	local List = {}
	
	if p1.isTrustedConnection then
		table.insert(List, InsigniaTypeModule.Trusted)
	end
	if p1.isVerified then
		table.insert(List, InsigniaTypeModule.Verified)
	end
	if p1.isRobloxSubscriber then
		table.insert(List, InsigniaTypeModule.RobloxPlus)
	end
	if p1.isRobloxAdmin then
		table.insert(List, InsigniaTypeModule.RobloxAdmin)
	end
	return List
end