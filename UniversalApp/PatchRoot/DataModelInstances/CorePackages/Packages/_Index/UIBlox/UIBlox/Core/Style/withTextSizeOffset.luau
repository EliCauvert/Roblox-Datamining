-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent
local RoactModule = require(Parent.Parent.Parent.Parent.Roact)
local StyleConsumerModule = require(Parent.StyleConsumer)

return function(Callback)
	-- upvalues: RoactModule (copy), StyleConsumerModule (copy)
	assert(type(Callback) == "function", "Expect renderCallback to be a function.")
	
	return RoactModule.createElement(StyleConsumerModule, {
		render = function(p1)
			-- upvalues: Callback (copy)
			return Callback(p1.derivedValues.textSizeOffset)
		end
	})
end