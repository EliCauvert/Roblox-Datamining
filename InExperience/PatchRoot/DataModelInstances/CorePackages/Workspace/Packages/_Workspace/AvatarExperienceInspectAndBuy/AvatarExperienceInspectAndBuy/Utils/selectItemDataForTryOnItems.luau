-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local _ = require(AvatarExperienceInspectAndBuy.Types)
local _ = require(Parent.AvatarExperienceRodux)
local BuildItemDataFromAXRoduxModule = require(AvatarExperienceInspectAndBuy.Utils.buildItemDataFromAXRodux)

return function(p1, List)
	-- upvalues: BuildItemDataFromAXRoduxModule (copy)
	local List1 = {}
	
	if not p1 or not List then
		return List1
	end
	for _, Value in List do
		local ItemDataFromAXRoduxModule = BuildItemDataFromAXRoduxModule(p1, Value.itemId, Value.itemType)
		
		if ItemDataFromAXRoduxModule then
			table.insert(List1, {
				itemData = ItemDataFromAXRoduxModule,
				isEquipped = Value.selectedInTryOnManager == true,
				ordering = Value.itemRecency or 0
			})
		end
	end
	table.sort(List1, function(A, B): boolean
		return if A.ordering == B.ordering then if A.itemData.id == B.itemData.id then tostring(A.itemData.itemType) < tostring(B.itemData.itemType) else tostring(A.itemData.id) < tostring(B.itemData.id) else A.ordering < B.ordering
	end)
	
	return List1
end