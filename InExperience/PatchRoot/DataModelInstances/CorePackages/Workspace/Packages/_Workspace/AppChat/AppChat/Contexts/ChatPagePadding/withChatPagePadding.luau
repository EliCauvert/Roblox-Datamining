-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local RoactModule = require(script:FindFirstAncestor("AppChat").Parent.Roact)
local ContextModule = require(script.Parent.Context)

return function(Callback)
	-- upvalues: RoactModule (copy), ContextModule (copy)
	assert(type(Callback) == "function", "Expect renderCallback to be a function.")
	
	return RoactModule.createElement(ContextModule.Consumer, { render = Callback })
end