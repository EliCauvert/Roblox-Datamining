-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.Parent.types)
local DefaultFunction = require(script.Parent.assetSource).default
local T = {}

return {
	load = function(Key)
		-- upvalues: T (ref), DefaultFunction (copy)
		local Entry = T[Key]
		
		if Entry then
			return Entry
		else
			local v1 = DefaultFunction(Key):catch(function(Err)
				-- upvalues: T (upval), Key (copy)
				T[Key] = nil
				error(Err)
			end)
			T[Key] = v1
			
			return v1
		end
	end,
	clearCache = function()
		-- upvalues: T (ref)
		T = {}
	end
}