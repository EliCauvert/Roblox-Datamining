-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local Boolean = require(Parent.LuauPolyfill).Boolean
local _ = require(Parent.GraphQL)

return {
	graphQLResultHasError = function(p1): boolean
		-- upvalues: Boolean (copy)
		return if Boolean.toJSBoolean(p1.errors) then #p1.errors > 0 else false
	end
}