-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local AssetTypeIdStringToMakeupType = require(AvatarExperienceCommon.Constants).ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE
local DestroyMakeupDescriptionsModule = require(AvatarExperienceCommon.Utils.Humanoid.destroyMakeupDescriptions)

return function(Parent, List)
	-- upvalues: DestroyMakeupDescriptionsModule (copy), AssetTypeIdStringToMakeupType (copy)
	DestroyMakeupDescriptionsModule(Parent)
	
	for i, Value in List do
		if AssetTypeIdStringToMakeupType[i] then
			for i1, Value1 in Value do
				local MakeupDescription = Instance.new("MakeupDescription")
				MakeupDescription.MakeupType = AssetTypeIdStringToMakeupType[i]
				MakeupDescription.AssetId = tonumber(i1) or 0
				MakeupDescription.Parent = Parent
				
				if Value1.order then
					MakeupDescription.Order = Value1.order
				end
			end
		end
	end
end