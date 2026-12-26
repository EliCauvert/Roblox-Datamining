-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local ConstantsModule = require(script:FindFirstAncestor("AvatarExperienceCommon").Constants)

return function(Humanoid: Humanoid)
	-- upvalues: ConstantsModule (copy)
	local AccessoryTypeToAssetTypeEntries = {}
	
	for i, Value in ConstantsModule.ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP do
		if ConstantsModule.ASSET_TYPE_TO_ACCESSORY_TYPE[tostring(i)] == nil then
			local HumanoidEntry = Humanoid[Value]
			
			if typeof(HumanoidEntry) == "number" and HumanoidEntry > 0 then
				AccessoryTypeToAssetTypeEntries[tostring(HumanoidEntry)] = tostring(i)
			elseif typeof(HumanoidEntry) == "string" and HumanoidEntry ~= "" then
				for i1 in HumanoidEntry:gmatch("([%d]+),?") do
					AccessoryTypeToAssetTypeEntries[i1] = tostring(i)
				end
			end
		end
	end
	for _, Accessory in Humanoid:GetAccessories(true) do
		AccessoryTypeToAssetTypeEntries[tostring(Accessory.AssetId)] = ConstantsModule.ACCESSORY_TYPE_TO_ASSET_TYPE[Accessory.AccessoryType]
	end
	return AccessoryTypeToAssetTypeEntries
end