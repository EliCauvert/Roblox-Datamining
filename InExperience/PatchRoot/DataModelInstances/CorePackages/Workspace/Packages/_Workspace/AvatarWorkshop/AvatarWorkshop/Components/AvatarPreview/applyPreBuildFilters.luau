-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local _ = require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)

return function(p1, List)
	local Data = {
		humanoidDescription = p1.humanoidDescription:Clone(),
		rigType = p1.rigType,
		gearId = p1.gearId
	}
	
	for _, Value in List do
		Data = Value(Data)
	end
	return Data
end