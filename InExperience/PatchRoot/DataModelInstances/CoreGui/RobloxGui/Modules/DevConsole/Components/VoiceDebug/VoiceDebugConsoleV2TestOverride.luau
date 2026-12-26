-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local ForTesting = nil

return {
	get = function()
		-- upvalues: ForTesting (ref)
		return ForTesting
	end,
	setForTesting = function(Value)
		-- upvalues: ForTesting (ref)
		local ForTesting1 = ForTesting
		ForTesting = Value
		
		return ForTesting1
	end
}