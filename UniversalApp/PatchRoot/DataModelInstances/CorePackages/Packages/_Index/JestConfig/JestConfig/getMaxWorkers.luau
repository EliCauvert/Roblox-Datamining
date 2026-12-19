local Parent = script.Parent.Parent
local _ = require(Parent.LuauPolyfill)
local _ = require(Parent.JestTypes)

return {
	default = function(_, _): number
		return 1
	end
}