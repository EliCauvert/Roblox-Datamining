-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local IsMakeupAssetTypeModule = require(script:FindFirstAncestor("AvatarExperienceCommon").Utils.isMakeupAssetType)
local SelectTryOnItemsModule = require(script.Parent.selectTryOnItems)

return function(p1): boolean
	-- upvalues: SelectTryOnItemsModule (copy), IsMakeupAssetTypeModule (copy)
	for _, Value in SelectTryOnItemsModule(p1) do
		if Value.selectedInTryOnManager and Value.itemType and IsMakeupAssetTypeModule(Value.itemSubType) then
			return true
		end
	end
	return false
end