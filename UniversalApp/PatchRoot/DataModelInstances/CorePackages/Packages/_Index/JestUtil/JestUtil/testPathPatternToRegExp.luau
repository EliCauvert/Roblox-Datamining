local Parent = script.Parent.Parent
local RegExpModule = require(Parent.RegExp)
local _ = require(Parent.JestTypes)

return {
	default = function(p1)
		-- upvalues: RegExpModule (copy)
		return RegExpModule(p1, "i")
	end
}