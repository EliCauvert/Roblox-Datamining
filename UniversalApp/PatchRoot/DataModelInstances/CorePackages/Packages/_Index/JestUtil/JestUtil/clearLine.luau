local Parent = script.Parent.Parent
local Boolean = require(Parent.LuauPolyfill).Boolean
local _ = require(Parent.RobloxShared)

return {
	default = function(p1)
		-- upvalues: Boolean (copy)
		if Boolean.toJSBoolean(p1.isTTY) then
			p1:write("\27[999D\27[K")
		end
	end
}