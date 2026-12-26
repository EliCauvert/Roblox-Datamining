-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ConstantsModule = require(script:FindFirstAncestor("PeopleReactView").Constants)

return function(Value: number): boolean
	-- upvalues: ConstantsModule (copy)
	return Value > 0 and math.round(Value) < ConstantsModule.PEOPLEPAGE.STACKED_ROW_MAX_WINDOW_WIDTH
end