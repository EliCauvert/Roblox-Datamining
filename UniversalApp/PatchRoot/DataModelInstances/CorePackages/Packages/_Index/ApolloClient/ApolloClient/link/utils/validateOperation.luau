-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local InvariantError = require(Parent.jsutils.invariant).InvariantError
local _ = require(script.Parent.Parent.core.types)

return {
	validateOperation = function(p1)
		-- upvalues: Object (copy), Array (copy), InvariantError (copy)
		local List = {
			"query",
			"operationName",
			"variables",
			"extensions",
			"context"
		}
		
		for _, Value in ipairs(Object.keys(p1)) do
			if Array.indexOf(List, Value) < 0 then
				error(InvariantError.new(("illegal argument: %s"):format(Value)))
			end
		end
		return p1
	end
}