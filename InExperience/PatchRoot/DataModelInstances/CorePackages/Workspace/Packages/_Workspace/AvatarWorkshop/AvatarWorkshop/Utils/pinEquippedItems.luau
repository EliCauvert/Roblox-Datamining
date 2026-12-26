-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script:FindFirstAncestor("AvatarWorkshop").Parent.DataHydration.AvatarInventory)

return function(List, ItemIds)
	local Buffer = table.create(#ItemIds + #List)
	local T = {}
	
	for _, ItemId in ItemIds do
		if not T[ItemId] then
			T[ItemId] = true
			table.insert(Buffer, { itemType = "Asset", itemId = ItemId })
		end
	end
	for _, Value in List do
		if Value.itemType ~= "Asset" or not T[Value.itemId] then
			table.insert(Buffer, Value)
		end
	end
	return Buffer
end