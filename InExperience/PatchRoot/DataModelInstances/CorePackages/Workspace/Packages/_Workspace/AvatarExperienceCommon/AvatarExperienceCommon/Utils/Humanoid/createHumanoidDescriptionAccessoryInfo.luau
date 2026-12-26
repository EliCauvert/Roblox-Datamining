-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local ConstantsModule = require(AvatarExperienceCommon.Constants)
local _ = require(AvatarExperienceCommon.Types.CategoryTypes.CategoryTypes)
local _ = require(AvatarExperienceCommon.Types.CommonTypes)

return function(p1, p2, p3)
	-- upvalues: ConstantsModule (copy)
	local Number: number? = tonumber(p2)
	assert(Number ~= nil, "assetIdAsNumber is not nil. Silence type checker.")
	local p4 = p3 or {}
	
	return {
		AssetId = Number,
		Order = p4.order,
		AccessoryType = p4.type or ConstantsModule.ASSET_TYPE_TO_ACCESSORY_TYPE[p1],
		IsLayered = p4.isLayered,
		Position = p4.position,
		Rotation = p4.rotation,
		Scale = p4.scale
	}
end