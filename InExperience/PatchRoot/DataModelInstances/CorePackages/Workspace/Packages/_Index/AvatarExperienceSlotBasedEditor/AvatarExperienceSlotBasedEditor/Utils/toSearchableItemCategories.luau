-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AvatarExperienceSlotBasedEditor = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")
local InventorySearchConstantsModule = require(AvatarExperienceSlotBasedEditor.InventorySearchConstants)
local _ = require(AvatarExperienceSlotBasedEditor.Enums.InventorySearchItemType)
local _ = require(AvatarExperienceSlotBasedEditor.Types)
local SearchableSubtypesByItemType = InventorySearchConstantsModule.SearchableSubtypesByItemType

return function(List)
	-- upvalues: SearchableSubtypesByItemType (copy)
	local List1 = {}
	
	for _, Value in List do
		local Lowered = string.lower(Value.itemType)
		local SearchableSubtypesByItemTypeEntry = SearchableSubtypesByItemType[Lowered]
		
		if SearchableSubtypesByItemTypeEntry and SearchableSubtypesByItemTypeEntry[Value.itemSubType] then
			table.insert(List1, { itemType = Lowered, itemSubType = Value.itemSubType })
		end
	end
	return List1
end