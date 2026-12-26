-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local GetFStringUGCLCAllowedAssetTypeIdsModule = require(Parent.flags.getFStringUGCLCAllowedAssetTypeIds)

return {
	isRigidAccessoryAllowed = function(p1): boolean
		-- upvalues: ConstantsModule (copy)
		local AssetType = ConstantsModule.ASSET_TYPE_INFO[p1]
		
		return AssetType ~= nil and AssetType.rigidAllowed == true
	end,
	isLayeredClothingAllowed = function(p1): boolean
		-- upvalues: GetFStringUGCLCAllowedAssetTypeIdsModule (copy)
		return table.find(string.split(GetFStringUGCLCAllowedAssetTypeIdsModule(), ","), (tostring(p1.Value))) ~= nil
	end
}