-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script:FindFirstAncestor("GameFilters").Parent.DiscoveryTypes)

return function(List)
	local SelectedOptionIds = {}
	
	for _, Value in List do
		if Value.selectedOptionId ~= Value.defaultOptionId then
			SelectedOptionIds[Value.filterType] = Value.selectedOptionId
		end
	end
	return SelectedOptionIds
end