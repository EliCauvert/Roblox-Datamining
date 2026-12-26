-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local _ = require(script:FindFirstAncestor("InExperienceShop").Types)

return function(Tbl1, Key, Id, ItemType, Value: number)
	local Tbl = Tbl1[Key]
	
	if Tbl == nil then
		return Tbl1
	end
	local Index = nil
	
	for i, Item in Tbl.items do
		if Item.itemType == ItemType and Item.id == Id then
			Index = i
			break
		end
	end
	if Index == nil then
		return Tbl1
	end
	local ClampedValue = math.clamp(Value, 1, #Tbl.items)
	
	if Index == ClampedValue then
		return Tbl1
	else
		local Item1 = Tbl.items[Index]
		local Copy = table.clone(Tbl.items)
		table.remove(Copy, Index)
		table.insert(Copy, ClampedValue, Item1)
		local Copy1 = table.clone(Tbl)
		Copy1.items = Copy
		local Copy2 = table.clone(Tbl1)
		Copy2[Key] = Copy1
		
		return Copy2
	end
end