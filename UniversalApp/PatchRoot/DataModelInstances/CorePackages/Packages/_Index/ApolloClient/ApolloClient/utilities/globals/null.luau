-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Boolean = require(script.Parent.Parent.Parent.Parent.LuauPolyfill).Boolean
local Metatable = { __value = "null" }

return {
	NULL = Metatable,
	toJSBoolean = function(p1): boolean
		-- upvalues: Boolean (copy), Metatable (copy)
		return Boolean.toJSBoolean(p1) and p1 ~= Metatable
	end
}