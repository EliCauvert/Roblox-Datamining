-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Components.BaseMenu)
local _ = require(Foundation.Components.Types)

local function markSelectedItem(Items, Id)
	-- upvalues: markSelectedItem (copy)
	if Id == nil then
		return Items, nil
	end
	local List = {}
	local v1 = nil
	
	for _, Item in Items do
		if not Item.id then
			if Item.items then
				local MarkSelectedItemResult, MarkSelectedItemResult2 = markSelectedItem(Item.items, Id)
				table.insert(List, { title = Item.title, items = MarkSelectedItemResult })
				v1 = v1 or MarkSelectedItemResult2
			end
			continue
		end
		local Item1 = Item
		
		if Item.id == Id then
			Item1 = table.clone(Item)
			Item1.isChecked = true
			v1 = Item1
		end
		table.insert(List, Item1)
	end
	return List, v1
end

return markSelectedItem