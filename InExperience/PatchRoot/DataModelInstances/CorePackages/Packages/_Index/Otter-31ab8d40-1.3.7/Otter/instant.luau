-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local _ = require(script.Parent.types)

return function(StartingValue)
	return {
		step = function()
			-- upvalues: StartingValue (copy)
			return { complete = true, value = StartingValue }
		end,
		startingValue = StartingValue
	}
end