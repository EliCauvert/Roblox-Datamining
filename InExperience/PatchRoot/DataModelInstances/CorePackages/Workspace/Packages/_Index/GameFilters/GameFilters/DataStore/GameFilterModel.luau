-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("GameFilters").Parent
local ArgCheckModule = require(Parent.ArgCheck)
local _ = require(Parent.DiscoveryTypes)
local FFlagLuaAppChartsFilterOptionTextTag = require(Parent.SharedFlags).FFlagLuaAppChartsFilterOptionTextTag
local Module = {
	new = function()
		return {}
	end
}

function Module.mockFromExploreApi(Text, p1)
	-- upvalues: Module (copy), FFlagLuaAppChartsFilterOptionTextTag (copy)
	local FromExploreJsonDataResult = Module.fromExploreJsonData({
		filterType = "",
		filterDisplayName = "",
		filterId = Text,
		filterOptions = {
			{
				optionDisplayName = "",
				optionId = Text .. "_option",
				optionContextTag = if FFlagLuaAppChartsFilterOptionTextTag then Text .. "_context" else nil
			}
		},
		defaultOptionId = Text .. "_option",
		selectedOptionId = Text .. "_option",
		inactiveOptionIds = { Text .. "_option" }
	})
	FromExploreJsonDataResult.selectedOptionDisplayName = p1 or ""
	
	return FromExploreJsonDataResult
end

function Module.fromExploreJsonData(p1)
	-- upvalues: Module (copy), FFlagLuaAppChartsFilterOptionTextTag (copy), ArgCheckModule (copy)
	local NewModule = Module.new()
	NewModule.filterId = p1.filterId
	NewModule.filterType = p1.filterType
	NewModule.filterDisplayName = p1.filterDisplayName
	NewModule.defaultOptionId = p1.defaultOptionId
	NewModule.selectedOptionId = p1.selectedOptionId
	
	if p1.inactiveOptionIds then
		local InactiveOptionIds = {}
		
		for _, InactiveOptionId in p1.inactiveOptionIds do
			InactiveOptionIds[InactiveOptionId] = true
		end
		NewModule.inactiveOptionIds = InactiveOptionIds
	end
	local FilterOptions = {}
	
	for _, FilterOption in ipairs(p1.filterOptions) do
		table.insert(FilterOptions, {
			optionId = FilterOption.optionId,
			optionDisplayName = FilterOption.optionDisplayName,
			optionContextTag = if FFlagLuaAppChartsFilterOptionTextTag then FilterOption.optionContextTag else nil
		})
		
		if FilterOption.optionId == p1.selectedOptionId then
			ArgCheckModule.assert(NewModule.selectedOptionDisplayName == nil, "Multiple selected options found")
			NewModule.selectedOptionDisplayName = FilterOption.optionDisplayName
		end
	end
	NewModule.filterOptions = FilterOptions
	
	return NewModule
end

return Module