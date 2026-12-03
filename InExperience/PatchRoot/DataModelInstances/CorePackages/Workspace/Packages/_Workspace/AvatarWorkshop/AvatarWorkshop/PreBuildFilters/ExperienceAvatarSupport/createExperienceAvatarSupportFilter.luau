local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local _ = require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)

return function(p1)
	return function(p2)
		-- upvalues: p1 (copy)
		return {
			humanoidDescription = p2.humanoidDescription,
			rigType = p1 or p2.rigType,
			gearId = p2.gearId
		}
	end
end