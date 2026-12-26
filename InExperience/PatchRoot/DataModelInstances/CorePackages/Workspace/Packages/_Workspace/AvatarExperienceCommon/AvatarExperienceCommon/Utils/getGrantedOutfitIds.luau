-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local OutfitTypesModule = require(AvatarExperienceCommon.Enums.OutfitTypes)
local _ = require(AvatarExperienceCommon.Types.CategoryTypes.CategoryTypes)
local NonEditableMakeupGrantKey = require(AvatarExperienceCommon.Constants).NON_EDITABLE_MAKEUP_GRANT_KEY

return function(p1, Avatar, p2)
	-- upvalues: OutfitTypesModule (copy), NonEditableMakeupGrantKey (copy)
	if not p1 then
		return {}
	end
	local List = {}
	local T = {}
	
	for _, Value in if Avatar == OutfitTypesModule.Avatar then if p2 == nil then {
		OutfitTypesModule.EditableAvatar,
		OutfitTypesModule.Avatar
	} elseif p2 then { OutfitTypesModule.EditableAvatar } else { OutfitTypesModule.Avatar } elseif Avatar == OutfitTypesModule.Makeup then if p2 == nil then { OutfitTypesModule.Makeup, NonEditableMakeupGrantKey } elseif p2 then { OutfitTypesModule.Makeup } else { NonEditableMakeupGrantKey } else { Avatar } do
		local GrantedOutfitsByTypeEntry = p1.grantedOutfitsByType[Value]
		
		if GrantedOutfitsByTypeEntry then
			for _, Value1 in GrantedOutfitsByTypeEntry do
				local Text = tostring(Value1)
				
				if not T[Text] then
					T[Text] = true
					table.insert(List, Text)
				end
			end
		end
	end
	return List
end