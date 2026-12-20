local Parent = script.Parent.Parent
local _ = require(Parent.LuauPolyfill)
local _ = require(Parent.JestTypes)

return {
	default = function(_, _)
		return nil
	end
}