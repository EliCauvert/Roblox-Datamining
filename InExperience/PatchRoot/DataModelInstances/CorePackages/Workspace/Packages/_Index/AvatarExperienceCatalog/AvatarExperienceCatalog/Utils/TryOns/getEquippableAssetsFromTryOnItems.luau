-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Constants = require(script:FindFirstAncestor("AvatarExperienceCatalog").Parent.AvatarExperienceCommon).Constants

return function(List)
	-- upvalues: Constants (copy)
	table.sort(List, function(A, B): boolean
		return tonumber(A.itemRecency) < tonumber(B.itemRecency)
	end)
	local List1 = {}
	
	for _, Value in List do
		if Value.itemId ~= Constants.AVATAR_BLOCKY_DEFAULT_BUNDLE_ID then
			if Value.itemType == Enum.AvatarItemType.Asset.Name then
				table.insert(List1, {
					assetId = Value.itemId,
					assetTypeId = Value.itemSubType,
					order = Value.order
				})
			elseif Value.itemType == Enum.AvatarItemType.Bundle.Name then
				for AssetId, Value1 in Value.bundleInfo do
					table.insert(List1, {
						assetId = AssetId,
						assetTypeId = Value1.assetType,
						headShape = if Value1 then Value1.headShape else nil
					})
				end
			end
		end
	end
	return List1
end