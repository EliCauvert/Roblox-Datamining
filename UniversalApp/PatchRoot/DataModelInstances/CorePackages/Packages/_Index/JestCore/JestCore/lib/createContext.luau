local Parent = script.Parent.Parent.Parent
local _ = require(Parent.JestTypes)
local _ = require(Parent.JestRuntime)

return {
	default = function(Config, _)
		return { config = Config }
	end
}