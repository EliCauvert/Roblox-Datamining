-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local IsMakeupAssetTypeModule = require(script:FindFirstAncestor("AvatarExperienceCommon").Utils.isMakeupAssetType)
local SelectTryOnItemsModule = require(script.Parent.selectTryOnItems)
local SelectEquippedLayeredMakeupAssetsModule = require(script.Parent.selectEquippedLayeredMakeupAssets)

return function(p1): number
	-- upvalues: SelectEquippedLayeredMakeupAssetsModule (copy), SelectTryOnItemsModule (copy), IsMakeupAssetTypeModule (copy)
	local Count = #SelectEquippedLayeredMakeupAssetsModule(p1)
	local Count1 = 0
	
	for _, Value in SelectTryOnItemsModule(p1) do
		if Value.selectedInTryOnManager and Value.itemType and IsMakeupAssetTypeModule(Value.itemSubType) then
			Count1 += 1
		end
	end
	return Count + Count1
end