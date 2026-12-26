-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local _ = require(script:FindFirstAncestor("AvatarExperienceCatalog").Components.ResultsList.WidgetListInfoViewModel)
local Set = { Asset = true, Bundle = true, Look = true }

return function(p1, List, p2, p3: number)
	-- upvalues: Set (copy)
	local Smallest: number = if p3 then math.min(p3, #p1) else #p1
	for i = 1, Smallest do
		local v1 = p1[i]
		local Text = tostring(v1.type)
		local Text1 = tostring(v1.id)
		
		if Set[Text] then
			local v2 = p2[Text] or {}
			
			if not v2[Text1] then
				v2[Text1] = true
				p2[Text] = v2
				table.insert(List, v1)
			end
		end
	end
end