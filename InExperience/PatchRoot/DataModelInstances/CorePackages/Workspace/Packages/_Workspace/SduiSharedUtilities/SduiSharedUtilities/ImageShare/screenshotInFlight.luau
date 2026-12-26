-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local InFlight = false

return {
	isInFlight = function()
		-- upvalues: InFlight (ref)
		return InFlight
	end,
	setInFlight = function(Value)
		-- upvalues: InFlight (ref)
		InFlight = Value
	end
}