-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script:FindFirstAncestor("AvatarExperienceCatalog").Components.ResultsList.WidgetListInfoViewModel)

return function(List)
	local List1 = {}
	
	for i in List do
		local Number: number? = tonumber(i)
		
		if Number then
			table.insert(List1, Number)
		end
	end
	table.sort(List1)
	local List2 = {}
	
	for _, Position in List1 do
		local Item = List[tostring(Position)]
		
		if Item.content and #Item.content > 0 then
			table.insert(List2, { position = Position, widget = Item })
		end
	end
	return List2
end