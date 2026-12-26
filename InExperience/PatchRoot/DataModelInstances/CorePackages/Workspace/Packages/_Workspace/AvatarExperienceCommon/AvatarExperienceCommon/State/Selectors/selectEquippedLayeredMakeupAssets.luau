-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ConstantsModule = require(script:FindFirstAncestor("AvatarExperienceCommon").Constants)

return function(p1)
	-- upvalues: ConstantsModule (copy)
	local EquippedAssets = p1.AvatarExperience.AvatarEditor.Character.EquippedAssets
	
	if EquippedAssets == nil then
		return {}
	end
	local List = {}
	
	for i, _ in ConstantsModule.ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE do
		if EquippedAssets[i] then
			for _, Value in EquippedAssets[i] do
				table.insert(List, Value)
			end
		end
	end
	return List
end