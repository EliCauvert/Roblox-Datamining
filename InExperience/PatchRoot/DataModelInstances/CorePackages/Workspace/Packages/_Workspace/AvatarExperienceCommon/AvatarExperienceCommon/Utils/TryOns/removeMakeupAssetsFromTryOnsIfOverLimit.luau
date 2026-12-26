-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local _ = require(AvatarExperienceCommon.Parent.AvatarExperienceModel)
local ConstantsModule = require(AvatarExperienceCommon.Constants)

function removeMakeupAssetsFromTryOnsIfOverLimit(List)
	-- upvalues: ConstantsModule (copy)
	local Count = 0
	local Smallest = math.huge
	
	for i, Value in List do
		if ConstantsModule.ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE[Value.itemSubType] then
			Count += 1
			Smallest = math.min(Value.itemRecency, Smallest)
		end
	end
	if ConstantsModule.MAX_MAKEUP_LAYERS < Count then
		for i, Value in List do
			if Value.itemRecency == Smallest then
				List[i] = nil
			end
		end
	end
	return List
end

return removeMakeupAssetsFromTryOnsIfOverLimit