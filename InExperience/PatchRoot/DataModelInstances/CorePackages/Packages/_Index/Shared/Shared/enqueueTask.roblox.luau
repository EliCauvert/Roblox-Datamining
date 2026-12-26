-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local SetTimeoutFunction = require(script.Parent.Parent.LuauPolyfill).setTimeout

return function(p1)
	-- upvalues: SetTimeoutFunction (copy)
	return SetTimeoutFunction(p1, 0)
end