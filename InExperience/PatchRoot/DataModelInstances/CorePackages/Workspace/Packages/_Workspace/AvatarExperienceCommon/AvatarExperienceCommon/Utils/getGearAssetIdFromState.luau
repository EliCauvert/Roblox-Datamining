-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AssetTypeNameToIdString = require(script:FindFirstAncestor("AvatarExperienceCommon").Constants).ASSET_TYPE_NAME_TO_ID_STRING
local GetEquippedAssetIdsForTypeModule = require(script.Parent.getEquippedAssetIdsForType)

return function(p1): number
	-- upvalues: GetEquippedAssetIdsForTypeModule (copy), AssetTypeNameToIdString (copy)
	local EquippedAssets = p1.AvatarEditor.Character.EquippedAssets
	
	if EquippedAssets == nil then
		return 0
	else
		local _, Value = next((GetEquippedAssetIdsForTypeModule(EquippedAssets, AssetTypeNameToIdString.Gear)))
		
		return Value and tonumber(Value) or 0
	end
end