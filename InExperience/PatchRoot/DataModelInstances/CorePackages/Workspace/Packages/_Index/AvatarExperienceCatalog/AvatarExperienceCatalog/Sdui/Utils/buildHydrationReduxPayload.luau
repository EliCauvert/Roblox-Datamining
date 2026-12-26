-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local _ = require(AvatarExperienceCatalog.Parent.AvatarExperienceRodux)
local _ = require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)

return function(List, List1)
	local T = {}
	
	for _, Value in List do
		local Type = Value.type
		local Text = tostring(Value.id)
		
		if not T[Type] then
			T[Type] = {}
		end
		local Copy = table.clone(Value)
		Copy.id = Text
		T[Type][Text] = Copy
	end
	for _, Value in List1 do
		local Type = Value.type
		local Text = tostring(Value.id)
		
		if not T[Type] then
			T[Type] = {}
		end
		if not T[Type][Text] then
			T[Type][Text] = { failedToHydrate = true, id = Text, type = Type }
		end
	end
	return T
end