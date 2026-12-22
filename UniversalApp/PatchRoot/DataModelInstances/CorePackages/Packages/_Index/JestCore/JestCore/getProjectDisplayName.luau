local Parent = script.Parent.Parent
local Boolean = require(Parent.LuauPolyfill).Boolean
local _ = require(Parent.JestTypes)

return {
	default = function(p1)
		-- upvalues: Boolean (copy)
		local Name = if typeof(p1.displayName) == "table" then p1.displayName.name else nil
		
		return Boolean.toJSBoolean(Name) and Name or nil
	end
}