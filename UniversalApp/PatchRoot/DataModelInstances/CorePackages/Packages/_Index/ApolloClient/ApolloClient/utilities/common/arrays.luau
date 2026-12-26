-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Array = require(script.Parent.Parent.Parent.Parent.LuauPolyfill).Array

return {
	isNonEmptyArray = function(p1)
		-- upvalues: Array (copy)
		return (function()
			-- upvalues: Array (upval), p1 (copy)
			if Array.isArray(p1) then
				return #p1 > 0
			else
				return Array.isArray(p1)
			end
		end)()
	end
}