-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local _ = require(script:FindFirstAncestor("VirtualEvents").Parent.GraphQLServer)

return function(p1)
	local EventCategories = p1.eventCategories
	
	if EventCategories == nil or #EventCategories == 0 then
		return nil
	end
	for _, EventCategory in ipairs(EventCategories) do
		if EventCategory ~= nil and EventCategory.rank == 0 then
			return EventCategory.category
		end
	end
	return nil
end