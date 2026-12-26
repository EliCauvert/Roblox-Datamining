-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Constants = require(script:FindFirstAncestor("AvatarExperienceCatalog").Parent.AvatarExperienceCommon).Constants

function getTryOnItemsContainsOnlyMakeupTypes(List): boolean
	-- upvalues: Constants (copy)
	if #List == 0 then
		return false
	end
	for _, Value in List do
		if not Constants.MAKEUP_LOOK_ASSET_TYPES[Value.itemSubType] then
			return false
		end
	end
	return true
end

return getTryOnItemsContainsOnlyMakeupTypes