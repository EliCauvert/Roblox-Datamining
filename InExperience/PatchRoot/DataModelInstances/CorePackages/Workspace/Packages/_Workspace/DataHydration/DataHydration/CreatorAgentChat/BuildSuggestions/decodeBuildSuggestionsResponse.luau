-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local FFlagBuildFTUXChipInfiniteScroll = require(script:FindFirstAncestor("DataHydration").Parent.SharedFlags).FFlagBuildFTUXChipInfiniteScroll

return function(p1)
	-- upvalues: FFlagBuildFTUXChipInfiniteScroll (copy)
	local Chips = if typeof(p1) == "table" then p1.chips else nil
	local Options = if typeof(Chips) == "table" then Chips.options else nil
	
	if typeof(Options) ~= "table" then
		error("build suggestions response is missing chips.options")
	end
	local Chips1 = {}
	
	for _, Option in Options do
		if typeof(Option) == "table" and typeof(Option.value) == "string" and Option.value ~= "" then
			table.insert(Chips1, {
				value = Option.value,
				id = if typeof(Option.id) == "string" and Option.id ~= "" then Option.id else nil
			})
		end
	end
	return {
		prompt = if typeof(p1.prompt) == "string" then p1.prompt else nil,
		seed = if FFlagBuildFTUXChipInfiniteScroll and typeof(p1.seed) == "string" then p1.seed else nil,
		cursor = if FFlagBuildFTUXChipInfiniteScroll and typeof(p1.cursor) == "string" then p1.cursor else nil,
		chips = Chips1
	}
end