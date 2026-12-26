-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ConstantsModule = require(script:FindFirstAncestor("PeopleReactView").Constants)

return function(p1, p2, Scale)
	-- upvalues: ConstantsModule (copy)
	local ClampedValue = math.clamp(math.floor(p2 / p1), ConstantsModule.PEOPLEPAGE.PEOPLE_CARDS.MIN_CARD_COLUMNS, ConstantsModule.PEOPLEPAGE.PEOPLE_CARDS.MAX_CARD_COLUMNS)
	
	return math.floor(p2 / ClampedValue) - math.ceil(Scale * (ClampedValue - 1) / ClampedValue), ClampedValue
end