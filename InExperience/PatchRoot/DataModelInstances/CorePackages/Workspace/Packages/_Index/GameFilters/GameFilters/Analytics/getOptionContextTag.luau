-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script:FindFirstAncestor("GameFilters").Parent.DiscoveryTypes)

return function(p1, OptionId)
	if OptionId == nil then
		return nil
	end
	for _, FilterOption in p1.filterOptions do
		if FilterOption.optionId == OptionId then
			return if FilterOption.optionContextTag and FilterOption.optionContextTag ~= "" then FilterOption.optionContextTag else nil
		end
	end
	return nil
end