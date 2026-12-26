-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("GameFilters").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local MutedErrorFunction = require(Parent.Loggers).mutedError
local TModule = require(Parent.t)
local FFlagLuaAppChartsFilterOptionTextTag = require(Parent.SharedFlags).FFlagLuaAppChartsFilterOptionTextTag
local StrictInterfaceResult = TModule.strictInterface({
	buttonName = TModule.string,
	filterId = TModule.string,
	selectedOptionId = TModule.string,
	previousOptionId = TModule.optional(TModule.string),
	selectedOptionContextTag = if FFlagLuaAppChartsFilterOptionTextTag then TModule.optional(TModule.string) else nil,
	previousOptionContextTag = if FFlagLuaAppChartsFilterOptionTextTag then TModule.optional(TModule.string) else nil,
	gameSetTypeId = TModule.string,
	gameSetTargetId = TModule.optional(TModule.number),
	sortPos = TModule.number,
	isActive = TModule.optional(TModule.boolean)
})
local Map = { [AppPage.Games] = StrictInterfaceResult }

return function(p1, p2, p3)
	-- upvalues: Map (copy), MutedErrorFunction (copy)
	local Entry = Map[p2]
	
	if Entry then
		local EntryResult, EntryResult2 = Entry(p3)
		
		if not EntryResult then
			MutedErrorFunction(EntryResult2)
		end
	else
		MutedErrorFunction(string.format("Missing interface for eventContext %s to type check gamesFilterClick event parameters", p2))
	end
	p1:sendEventDeferred(p2, "gamesFilterClick", p3)
end